program VerifyPdfHoles;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  System.Classes,
  System.IOUtils,
  ModelTypes in 'ModelTypes.pas',
  MaterialMapper in 'MaterialMapper.pas',
  NatuzziExcelReader in 'NatuzziExcelReader.pas',
  PdfHoleReader in 'PdfHoleReader.pas',
  LibXL in 'LibXL.pas';

const
  SampleFolder = '..\data test\Mod C349';

var
  Model: TModel;
  Mapper: TMaterialMapper;
  Reader: TNatuzziExcelReader;
  HoleReader: TPdfHoleReader;
  Log: TStringList;
  Codes: TArray<string>;
  Code: string;
  Part: TPart;

begin
  Model := TModel.Create;
  Mapper := TMaterialMapper.Create;
  Reader := TNatuzziExcelReader.Create(Mapper);
  HoleReader := TPdfHoleReader.Create;
  Log := TStringList.Create;
  try
    Mapper.LoadFromIni('MaterialeMapping.ini');
    Reader.LoadModel(TPath.GetFullPath(SampleFolder + '\C349.xlsx'), 'C349',
      TPath.GetFullPath(SampleFolder + '\c349'), Model, Log);
    HoleReader.LoadHolesFromFolder(TPath.GetFullPath(SampleFolder), Model, Log);

    Codes := ['1034319', '1033102', '1033106', '1033107', '1033108'];
    for Code in Codes do
    begin
      Part := Model.FindPartByOriginalCode(Code);
      if Assigned(Part) then
        Writeln(Part.OriginalCode, ' | ', Part.Code, ' | ', Part.ExtraMachining,
          ' | ', Part.ExtraMachiningQuote);
    end;
  finally
    Log.Free;
    HoleReader.Free;
    Reader.Free;
    Mapper.Free;
    Model.Free;
  end;
end.
