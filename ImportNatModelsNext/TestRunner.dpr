program TestRunner;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  System.Classes,
  System.Types,
  System.IOUtils,
  Data.DB,
  ModelTypes in 'ModelTypes.pas',
  MaterialMapper in 'MaterialMapper.pas',
  NatuzziExcelReader in 'NatuzziExcelReader.pas',
  PdfHoleReader in 'PdfHoleReader.pas',
  TechnicalSheetExporter in 'TechnicalSheetExporter.pas',
  LibXL in 'LibXL.pas',
  Uni,
  MySQLUniProvider,
  AppConfig,
  ModelRepository;

type
  TSampleResult = record
    ModelCode: string;
    VersionCount: Integer;
    PartCount: Integer;
    MissingDxfCount: Integer;
    HoleQuoteCount: Integer;
    ExportFile: string;
  end;

function FindFirstXlsx(const Folder: string): string;
var
  Files: TStringDynArray;
begin
  Result := '';
  Files := TDirectory.GetFiles(Folder, '*.xlsx', TSearchOption.soTopDirectoryOnly);
  if Length(Files) > 0 then
    Result := Files[0];
end;

function FindDxfFolder(const Folder, ModelCode: string): string;
var
  Candidate: string;
begin
  Candidate := TPath.Combine(Folder, ModelCode);
  if TDirectory.Exists(Candidate) then
    Exit(Candidate);

  Candidate := TPath.Combine(Folder, LowerCase(ModelCode));
  if TDirectory.Exists(Candidate) then
    Exit(Candidate);

  Result := Folder;
end;

function CountMissingDxf(AModel: TModel): Integer;
var
  I: Integer;
  Part: TPart;
begin
  Result := 0;
  for I := 0 to AModel.PartCount - 1 do
  begin
    Part := AModel.Parts[I];
    if (Part.DxfFile <> '') and not TFile.Exists(Part.DxfFile) then
      Inc(Result);
  end;
end;

function CountHoleQuotes(AModel: TModel): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to AModel.PartCount - 1 do
    if AModel.Parts[I].ExtraMachiningQuote <> '' then
      Inc(Result);
end;

function TestSample(const SampleFolder, OutputRoot, MappingFile: string): TSampleResult;
var
  Model: TModel;
  Mapper: TMaterialMapper;
  Reader: TNatuzziExcelReader;
  HoleReader: TPdfHoleReader;
  Exporter: TTechnicalSheetExporter;
  Log: TStringList;
  ValidationErrors: TStringList;
  XlsxFile: string;
  DxfFolder: string;
  OutputFolder: string;
begin
  XlsxFile := FindFirstXlsx(SampleFolder);
  if XlsxFile = '' then
    raise Exception.CreateFmt('Nessun file XLSX trovato in %s', [SampleFolder]);

  Result.ModelCode := TPath.GetFileNameWithoutExtension(XlsxFile);
  DxfFolder := FindDxfFolder(SampleFolder, Result.ModelCode);
  OutputFolder := TPath.Combine(OutputRoot, Result.ModelCode);
  ForceDirectories(OutputFolder);

  Model := TModel.Create;
  Mapper := TMaterialMapper.Create;
  Reader := TNatuzziExcelReader.Create(Mapper);
  HoleReader := TPdfHoleReader.Create;
  Exporter := TTechnicalSheetExporter.Create;
  Log := TStringList.Create;
  ValidationErrors := TStringList.Create;
  try
    Mapper.LoadFromIni(MappingFile);
    Reader.LoadModel(XlsxFile, Result.ModelCode, DxfFolder, Model, Log,
      ValidationErrors);
    if ValidationErrors.Count > 0 then
      raise Exception.CreateFmt('Anomalie materiali in %s:'#13#10'%s',
        [Result.ModelCode, ValidationErrors.Text]);
    HoleReader.LoadHolesFromFolder(SampleFolder, Model, Log);

    Result.VersionCount := Model.VersionCount;
    Result.PartCount := Model.PartCount;
    Result.MissingDxfCount := CountMissingDxf(Model);
    Result.HoleQuoteCount := CountHoleQuotes(Model);

    Exporter.ExportModel(Model, OutputFolder, Log);
    Result.ExportFile := TPath.Combine(OutputFolder, 'Nat' + Result.ModelCode + '.xlsx');
  finally
    ValidationErrors.Free;
    Log.Free;
    Exporter.Free;
    HoleReader.Free;
    Reader.Free;
    Mapper.Free;
    Model.Free;
  end;
end;

procedure TestDatabaseConnection(Report: TStrings);
var
  Provider: TMySQLUniProvider;
  Connection: TUniConnection;
  Query: TUniQuery;
  Config: TDatabaseConfig;

  procedure CheckTable(const TableName: string);
  begin
    Query.Close;
    Query.SQL.Text := 'SELECT COUNT(*) AS cnt FROM ' + TableName;
    Query.Open;
    Report.Add(Format('DB table %s: %d righe', [TableName, Query.FieldByName('cnt').AsInteger]));
  end;

begin
  Provider := TMySQLUniProvider.Create(nil);
  Connection := TUniConnection.Create(nil);
  Query := TUniQuery.Create(nil);
  try
    Config := LoadDatabaseConfig;
    Connection.ProviderName := 'MySQL';
    Connection.Server := Config.Server;
    Connection.Port := Config.Port;
    Connection.Database := Config.Database;
    Connection.Username := Config.Username;
    Connection.Password := Config.Password;
    Connection.LoginPrompt := False;
    Connection.Connect;

    Query.Connection := Connection;
    Query.SQL.Text := 'SELECT 1 AS ok';
    Query.Open;
    if Query.FieldByName('ok').AsInteger <> 1 then
      raise Exception.Create('Risposta DB non valida.');

    CheckTable('fusti');
    CheckTable('parti_fusto');
    CheckTable('fasi_di_lavorazione');
    CheckTable('composizione_fusto');
  finally
    Query.Free;
    Connection.Free;
    Provider.Free;
  end;
end;

procedure Run;
var
  DataRoot: string;
  OutputRoot: string;
  MappingFile: string;
  LogFile: string;
  Report: TStringList;
  SampleFolders: TStringDynArray;
  Folder: string;
  Result: TSampleResult;
begin
  DataRoot := TPath.GetFullPath('..\data test');
  OutputRoot := TPath.GetFullPath('..\test-output');
  MappingFile := TPath.GetFullPath('MaterialeMapping.ini');
  LogFile := TPath.Combine(OutputRoot, 'testrunner.log');
  Report := TStringList.Create;
  try

  Report.Add('Data root: ' + DataRoot);
  Report.Add('Output root: ' + OutputRoot);
  Report.Add('');

  ForceDirectories(OutputRoot);
  SampleFolders := TDirectory.GetDirectories(DataRoot, 'Mod *', TSearchOption.soTopDirectoryOnly);
  if Length(SampleFolders) = 0 then
    raise Exception.Create('Nessuna cartella campione trovata.');

  for Folder in SampleFolders do
  begin
    Result := TestSample(Folder, OutputRoot, MappingFile);
    Report.Add(Format('%s: versioni=%d parti=%d dxf_mancanti=%d quote_fori=%d export=%s',
      [Result.ModelCode, Result.VersionCount, Result.PartCount,
       Result.MissingDxfCount, Result.HoleQuoteCount, Result.ExportFile]));
  end;

  Report.Add('');
  Report.Add('DB connection: start');
  TestDatabaseConnection(Report);
  Report.Add('DB connection: OK');

  Report.SaveToFile(LogFile, TEncoding.UTF8);
  for Folder in Report do
    Writeln(Folder);
  finally
    Report.Free;
  end;
end;

begin
  try
    Run;
  except
    on E: Exception do
    begin
      ForceDirectories(TPath.GetFullPath('..\test-output'));
      TFile.WriteAllText(TPath.GetFullPath('..\test-output\testrunner-error.log'),
        E.ClassName + ': ' + E.Message, TEncoding.UTF8);
      Writeln('ERRORE: ', E.ClassName, ': ', E.Message);
      Halt(1);
    end;
  end;
end.
