unit AlphaCamProcessor;

interface

uses
  System.Classes,
  ModelTypes,
  AlphaCAMRouter_TLB;

type
  TAlphaCamProcessor = class
  private
    FAlphaCam: IAlphaCamApp;
    function AlphaCam: IAlphaCamApp;
    function ModelOutputFolder(const OutputFolder, ModelCode: string): string;
    procedure EnsureMaterialFolder(const OutputFolder, ModelCode, Material: string);
  public
    procedure ProcessModel(AModel: TModel; const OutputFolder: string; Log: TStrings;
      SkipExistingParts: Boolean = False);
  end;

implementation

uses
  System.SysUtils,
  System.Variants,
  System.IOUtils,
  DxfScassaAnalyzer;

function TAlphaCamProcessor.AlphaCam: IAlphaCamApp;
begin
  if not Assigned(FAlphaCam) then
    FAlphaCam := CoApp.Create;
  Result := FAlphaCam;
end;

procedure TAlphaCamProcessor.EnsureMaterialFolder(const OutputFolder, ModelCode, Material: string);
begin
  ForceDirectories(TPath.Combine(ModelOutputFolder(OutputFolder, ModelCode), Material));
end;

function TAlphaCamProcessor.ModelOutputFolder(const OutputFolder, ModelCode: string): string;
begin
  Result := TPath.Combine(OutputFolder, 'Nat' + ModelCode);
end;

procedure TAlphaCamProcessor.ProcessModel(AModel: TModel; const OutputFolder: string;
  Log: TStrings; SkipExistingParts: Boolean);
var
  I: Integer;
  Part: TPart;
  Missing: OleVariant;
  CodeValue: Variant;
  MaterialValue: Variant;
  ThicknessValue: Variant;
  RectResult: string;
  HasBussolotti : Boolean;
  RectParts: TArray<string>;
  MaterialFolder: string;
  DxfCopyName: string;
  DxfToOpen: string;
  ArdFileName: string;
  ScassaResult: TScassaResult;
begin
  if OutputFolder = '' then
    raise Exception.Create('Cartella output non impostata.');

  ForceDirectories(ModelOutputFolder(OutputFolder, AModel.Name));
  TVarData(Missing).VType := varError;

  Log.Add('Avvio ALPHACAM...');
  AlphaCam.New;
  AlphaCam.CadInputSettings.InputText := True;

  for I := 0 to AModel.PartCount - 1 do
  begin
    Part := AModel.Parts[I];
    if SkipExistingParts and Part.Existing then
    begin
      Log.Add(Format('Salto parte esistente %s (%s)', [Part.Code, Part.OriginalCode]));
      Continue;
    end;

    if Part.DxfFile = '' then
      Continue;

    if not FileExists(Part.DxfFile) then
    begin
      Log.Add(Format('DXF mancante: %s', [Part.DxfFile]));
      Continue;
    end;

    EnsureMaterialFolder(OutputFolder, AModel.Name, Part.Material);
    MaterialFolder := TPath.Combine(ModelOutputFolder(OutputFolder, AModel.Name), Part.Material);
    DxfCopyName := TPath.Combine(MaterialFolder, ExtractFileName(Part.DxfFile));
    ArdFileName := TPath.Combine(MaterialFolder, Part.Code + '.ard');

    Log.Add(Format('Elaboro %s (%s)', [Part.Code, Part.OriginalCode]));
    DxfToOpen := DxfCopyName;
    ScassaResult := TDxfScassaAnalyzer.CheckAndFix(Part.DxfFile, DxfCopyName);
    if ScassaResult.HasScassa or (ScassaResult.Status = ssError) then
      Log.Add('SCASSA: ' + ScassaResult.ToLogLine);
    if ScassaResult.Status in [ssNoScassa, ssError] then
      TFile.Copy(Part.DxfFile, DxfCopyName, True);

    AlphaCam.OpenDxfFile(DxfToOpen, True);
    if ScassaResult.HasScassa then
    begin
      Log.Add('SCASSA: eseguo macro ALPHACAM Scassa');
      AlphaCam.run('Artigianato.NatuzziUtility.Scassa',
        Missing, Missing, Missing, Missing, Missing, Missing, Missing, Missing);
    end;

    AlphaCam.run('Artigianato.NatuzziUtility.EliminaLayersInutili',
      Missing, Missing, Missing, Missing, Missing, Missing, Missing, Missing);

    CodeValue := Part.Code;
    MaterialValue := Part.Material;
    ThicknessValue := Part.Thickness;
    AlphaCam.run('Artigianato.NatuzziUtility.SetDatiSagoma',
      CodeValue, MaterialValue, ThicknessValue, I + 1000,
      Missing, Missing, Missing, Missing);

    AlphaCam.ActiveDrawing.ZoomAll;
    RectResult := AlphaCam.run('Artigianato.NatuzziUtility.GetRectXY',
      Missing, Missing, Missing, Missing, Missing, Missing, Missing, Missing);

    RectParts := RectResult.Split([';']);
    if Length(RectParts) = 2 then
    begin
      Part.Length := StrToFloatDef(RectParts[0], Part.Length);
      Part.Width := StrToFloatDef(RectParts[1], Part.Width);
    end;

    AlphaCam.ActiveDrawing.ZoomAll;
    AlphaCam.ActiveDrawing.SaveAs(ArdFileName);
    Part.AlphaCamFile := '\Nat' + AModel.Name + '\' + Part.Material + '\' + Part.Code + '.ard';

    // controlla se ha fori da 13.5 ; in tal caso probabilmente
    // si tratta di una parte che ha bussolotti
    HasBussolotti := AlphaCam.run('Artigianato.NatuzziUtility.IsThereBussole',
      Missing, Missing, Missing, Missing, Missing, Missing, Missing, Missing);


   if HasBussolotti then
   begin
    part.WorkPhase2Code := '09';
    part.WorkNotes2 := 'BUSSOLOTTI'

   end;


  end;

  Log.Add('Elaborazione ALPHACAM completata.');
end;

end.
