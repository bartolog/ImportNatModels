unit ImportWorkflow;

interface

uses
  System.Classes,
  ModelTypes,
  MaterialMapper,
  NatuzziExcelReader,
  PdfHoleReader,
  AlphaCamProcessor,
  ModelRepository,
  TechnicalSheetExporter;

type
  TImportRequest = record
    ModelCode: string;
    ExcelFile: string;
    DxfFolder: string;
    OutputFolder: string;
    MaterialMapFile: string;
    Database: TDatabaseConfig;
    AppendToExistingModel: Boolean;
    ReplaceSelectedMaterials: Boolean;
    SelectedMaterials: string;
  end;

  TImportWorkflow = class
  private
    FMapper: TMaterialMapper;
    FReader: TNatuzziExcelReader;
    FPdfHoleReader: TPdfHoleReader;
    FAlphaCamProcessor: TAlphaCamProcessor;
    FRepository: TModelRepository;
    FTechnicalSheetExporter: TTechnicalSheetExporter;
    FBlockingAnomalies: TStringList;
    FPreviewCompleted: Boolean;
    FAppendCodesPrepared: Boolean;
    procedure EnsureNoBlockingAnomalies;
    procedure PrepareAppendCodesIfNeeded(const Request: TImportRequest;
      AModel: TModel; Log: TStrings);
    function GetHasBlockingAnomalies: Boolean;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Preview(const Request: TImportRequest; AModel: TModel; Log: TStrings);
    procedure ProcessAlphaCam(const Request: TImportRequest; AModel: TModel; Log: TStrings);
    procedure ExportTechnicalSheet(const Request: TImportRequest; AModel: TModel; Log: TStrings);
    procedure RegisterDatabase(const Request: TImportRequest; AModel: TModel;
      Log: TStrings; IgnoreQuantityMismatch: Boolean = False);
    property HasBlockingAnomalies: Boolean read GetHasBlockingAnomalies;
    property PreviewCompleted: Boolean read FPreviewCompleted;
  end;

implementation

uses
  System.SysUtils,
  System.Math;

constructor TImportWorkflow.Create;
begin
  inherited;
  FMapper := TMaterialMapper.Create;
  FReader := TNatuzziExcelReader.Create(FMapper);
  FPdfHoleReader := TPdfHoleReader.Create;
  FAlphaCamProcessor := TAlphaCamProcessor.Create;
  FRepository := TModelRepository.Create;
  FTechnicalSheetExporter := TTechnicalSheetExporter.Create;
  FBlockingAnomalies := TStringList.Create;
  FBlockingAnomalies.Sorted := True;
  FBlockingAnomalies.Duplicates := dupIgnore;
end;

destructor TImportWorkflow.Destroy;
begin
  FBlockingAnomalies.Free;
  FTechnicalSheetExporter.Free;
  FRepository.Free;
  FAlphaCamProcessor.Free;
  FPdfHoleReader.Free;
  FReader.Free;
  FMapper.Free;
  inherited;
end;

procedure TImportWorkflow.EnsureNoBlockingAnomalies;
begin
  if HasBlockingAnomalies then
    raise Exception.CreateFmt(
      'Operazione bloccata: l''anteprima contiene %d anomalie. ' +
      'Correggere la mappatura materiali e rieseguire l''anteprima.',
      [FBlockingAnomalies.Count]);
end;

function TImportWorkflow.GetHasBlockingAnomalies: Boolean;
begin
  Result := FBlockingAnomalies.Count > 0;
end;

procedure TImportWorkflow.PrepareAppendCodesIfNeeded(const Request: TImportRequest;
  AModel: TModel; Log: TStrings);
begin
  if Request.AppendToExistingModel and (not Request.ReplaceSelectedMaterials) and
    (not FAppendCodesPrepared) then
  begin
    FRepository.PrepareAppendModelPartCodes(AModel, Request.Database, Log);
    FAppendCodesPrepared := True;
  end;
end;

procedure TImportWorkflow.ProcessAlphaCam(const Request: TImportRequest; AModel: TModel; Log: TStrings);
begin
  if AModel.PartCount = 0 then
  begin
    Log.Add('Il modello non e ancora stato caricato: eseguo prima l''anteprima.');
    Preview(Request, AModel, Log);
  end;

  EnsureNoBlockingAnomalies;
  PrepareAppendCodesIfNeeded(Request, AModel, Log);
  Log.Add('');
  Log.Add('Elaborazione DXF con ALPHACAM...');
  FAlphaCamProcessor.ProcessModel(AModel, Request.OutputFolder, Log,
    Request.AppendToExistingModel and (not Request.ReplaceSelectedMaterials));
end;

procedure TImportWorkflow.ExportTechnicalSheet(const Request: TImportRequest; AModel: TModel; Log: TStrings);
begin
  if AModel.PartCount = 0 then
  begin
    Log.Add('Il modello non e ancora stato caricato: eseguo prima l''anteprima.');
    Preview(Request, AModel, Log);
  end;

  EnsureNoBlockingAnomalies;
  PrepareAppendCodesIfNeeded(Request, AModel, Log);
  Log.Add('');
  Log.Add('Esportazione scheda tecnica...');
  FTechnicalSheetExporter.ExportModel(AModel, Request.OutputFolder, Log);
end;

procedure TImportWorkflow.RegisterDatabase(const Request: TImportRequest;
  AModel: TModel; Log: TStrings; IgnoreQuantityMismatch: Boolean);
var
  Materials: TStringList;
begin
  if AModel.PartCount = 0 then
  begin
    Log.Add('Il modello non e ancora stato caricato: eseguo prima l''anteprima.');
    Preview(Request, AModel, Log);
  end;

  EnsureNoBlockingAnomalies;
  PrepareAppendCodesIfNeeded(Request, AModel, Log);
  Log.Add('');
  Log.Add('Registrazione modello nel database...');
  Materials := TStringList.Create;
  try
    Materials.StrictDelimiter := True;
    Materials.Delimiter := ',';
    Materials.DelimitedText := Request.SelectedMaterials;
    FRepository.RegisterModel(AModel, Request.Database,
      Request.AppendToExistingModel, Request.ReplaceSelectedMaterials, Materials, Log,
      FAppendCodesPrepared, IgnoreQuantityMismatch);
  finally
    Materials.Free;
  end;
end;

procedure TImportWorkflow.Preview(const Request: TImportRequest; AModel: TModel; Log: TStrings);
var
  I: Integer;
  Version: TVersion;
  Part: TPart;
begin
  FPreviewCompleted := False;
  FAppendCodesPrepared := False;
  FBlockingAnomalies.Clear;
  Log.Clear;
  Log.Add('Caricamento mapping materiali...');
  FMapper.LoadFromIni(Request.MaterialMapFile);

  Log.Add('Lettura scheda Excel...');
  FReader.LoadModel(Request.ExcelFile, Request.ModelCode, Request.DxfFolder, AModel,
    Log, FBlockingAnomalies);
  FPdfHoleReader.LoadHolesFromFolder(ExtractFileDir(Request.ExcelFile), AModel, Log);

  Log.Add(Format('Modello: %s', [AModel.Name]));
  Log.Add(Format('Versioni: %d', [AModel.VersionCount]));
  Log.Add(Format('Parti: %d', [AModel.PartCount]));
  Log.Add('');
  Log.Add('Versioni:');

  for I := 0 to AModel.VersionCount - 1 do
  begin
    Version := AModel.Versions[I];
    Log.Add(Format('- %s  agganci=%d  gemella=%s',
      [Version.Code, Version.ItemCount, BoolToStr(Version.IsTwin, True)]));
  end;

  Log.Add('');
  Log.Add('Prime parti:');
  for I := 0 to Min(AModel.PartCount - 1, 49) do
  begin
    Part := AModel.Parts[I];
    Log.Add(Format('- %s orig=%s mat=%s sp=%.1f dim=%.1fx%.1f fase=%s',
      [Part.Code, Part.OriginalCode, Part.Material, Part.Thickness,
       Part.Length, Part.Width, Part.WorkPhase1Code]));
  end;

  Log.Add('');
  if HasBlockingAnomalies then
  begin
    Log.Add(Format('*** ANOMALIE BLOCCANTI: %d ***', [FBlockingAnomalies.Count]));
    for I := 0 to FBlockingAnomalies.Count - 1 do
      Log.Add('- ' + FBlockingAnomalies[I]);
    Log.Add('ALPHACAM, esportazione e registrazione database sono bloccati.');
    Log.Add('Correggere MaterialeMapping.ini e rieseguire l''anteprima.');
  end
  else
    Log.Add('Controlli anteprima: OK. Nessuna anomalia bloccante.');

  FPreviewCompleted := True;
end;

end.
