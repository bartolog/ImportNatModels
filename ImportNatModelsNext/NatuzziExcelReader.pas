unit NatuzziExcelReader;

interface

uses
  System.SysUtils,
  System.Classes,
  ModelTypes,
  MaterialMapper;

type
  ENatuzziImportError = class(Exception);

  TSheetDimeCol = (dcModello, dcVersione, dcQta, dcCodice, dcElem, dcVerso,
    dcTaglio, dcCodiceMateriale, dcMateriale, dcSpessore, dcRotazione, dcDoppio,
    dcLavorazioni, dcDataVariazione, dcDataModificaDxf, dcArea, dcPerimetro);

  TSchedaSheet = (ssInfo, ssDime, ssPannelli, ssFerramenta, ssLavorazioni,
    ssVersioniComponenti);

  TSheetPannelliCol = (pcModello, pcVersione, pcElemento, pcCodice, pcQta,
    pcDx, pcDy, pcDz, pcCodiceMateriale, pcMateriale, pcLavorazioni,
    pcDescComponente, pcDescFamiglia, pcDataVariazione);

  TNatuzziExcelReader = class
  private
    FMapper: TMaterialMapper;
    function NormalizeThickness(const Material: string; Thickness: Double): Double;
  public
    constructor Create(AMapper: TMaterialMapper);
    procedure LoadModel(const FileName, ModelCode, DxfFolder: string; AModel: TModel;
      Log: TStrings = nil; ValidationErrors: TStrings = nil);
  end;

implementation

uses
  System.StrUtils,
  LibXL;

constructor TNatuzziExcelReader.Create(AMapper: TMaterialMapper);
begin
  inherited Create;
  FMapper := AMapper;
end;

function TNatuzziExcelReader.NormalizeThickness(const Material: string; Thickness: Double): Double;
begin
  if SameText(Material, 'cartoncino') then
    Result := 1.3
  else
    Result := Trunc(Thickness);
end;

procedure TNatuzziExcelReader.LoadModel(const FileName, ModelCode, DxfFolder: string;
  AModel: TModel; Log: TStrings; ValidationErrors: TStrings);
var
  Book: TBook;
  InfoSheet: TSheet;
  DimeSheet: TSheet;
  PanelSheet: TSheet;
  HardwareSheet: TSheet;
  WorkSheet: TSheet;
  ComponentsSheet: TSheet;
  InfoRow: Integer;
  DimeRow: Integer;
  PanelRow: Integer;
  WorkRow: Integer;
  VersionText: string;
  VersionCodes: TArray<string>;
  Versions: TArray<TVersion>;
  I: Integer;
  MainVersion: TVersion;
  Item: TAssemblyItem;
  Part: TPart;
  OriginalCode: string;
  Material: string;
  WorkCode: string;
  WorkNote: string;

  function ReadMaterial(const RawMaterial: string): string;
  begin
    if not FMapper.TryNormalize(RawMaterial, Result) and Assigned(ValidationErrors) then
      ValidationErrors.Add(Format('Materiale non mappato: "%s".',
        [Trim(RawMaterial)]));
  end;

  function FindSheet(const ExpectedName: string; AllowSuffix: Boolean): TSheet;
  var
    SheetIndex: Integer;
    Candidate: TSheet;
    CandidateName: string;
  begin
    Result := nil;
    for SheetIndex := 0 to Book.sheetCount - 1 do
    begin
      Candidate := Book.getSheet(SheetIndex);
      CandidateName := string(Candidate.name);
      if SameText(CandidateName, ExpectedName) or
        (AllowSuffix and StartsText(ExpectedName + ' ', CandidateName)) then
        Exit(Candidate);
      Candidate.Free;
    end;
  end;

  procedure ReportSheet(const ExpectedName: string; Sheet: TSheet;
    Required: Boolean; const MissingDetails: string = '');
  begin
    if Assigned(Sheet) then
    begin
      if Assigned(Log) then
        Log.Add(Format('- %s: trovato ("%s").',
          [ExpectedName, string(Sheet.name)]));
      Exit;
    end;

    if Assigned(Log) then
      if Required then
        Log.Add(Format('- %s: NON TROVATO (foglio obbligatorio).', [ExpectedName]))
      else
        Log.Add(Format('- %s: non trovato (facoltativo%s).',
          [ExpectedName, MissingDetails]));

    if Required then
      raise ENatuzziImportError.CreateFmt(
        'Nella scheda Excel manca il foglio obbligatorio "%s".', [ExpectedName]);
  end;
begin
  if not FileExists(FileName) then
    raise ENatuzziImportError.CreateFmt('Scheda Excel non trovata: %s', [FileName]);

  AModel.Clear;
  AModel.Name := ModelCode;
  AModel.CustomerCode := '101';

  Book := TXmlBook.Create;
  InfoSheet := nil;
  DimeSheet := nil;
  PanelSheet := nil;
  HardwareSheet := nil;
  WorkSheet := nil;
  ComponentsSheet := nil;
  try
    Book.setKey('Roentgen', 'windows-2f292d0502caea0f69b66e64a3k4o6ef');
    Book.load(PAnsiChar(AnsiString(FileName)));

    if Assigned(Log) then
      Log.Add('Ricerca fogli nella scheda Excel:');

    InfoSheet := FindSheet('Info', True);
    ReportSheet('Info', InfoSheet, True);
    DimeSheet := FindSheet('Dime', False);
    ReportSheet('Dime', DimeSheet, True);
    PanelSheet := FindSheet('Pannelli', False);
    ReportSheet('Pannelli', PanelSheet, True);
    HardwareSheet := FindSheet('Ferramenta', False);
    ReportSheet('Ferramenta', HardwareSheet, False, ', ignorato');
    WorkSheet := FindSheet('Lavorazioni', False);
    ReportSheet('Lavorazioni', WorkSheet, False,
      ': nessuna fase aggiuntiva da importare');
    ComponentsSheet := FindSheet('Versioni_Componenti', False);
    ReportSheet('Versioni_Componenti', ComponentsSheet, False, ', ignorato');

    InfoRow := 1;
    DimeRow := 1;
    PanelRow := 1;

    while InfoSheet.readStr(InfoRow, 0) <> '' do
    begin
      VersionText := InfoSheet.readStr(InfoRow, 1);
      VersionCodes := VersionText.Split(['/']);
      SetLength(Versions, Length(VersionCodes));

      for I := Low(VersionCodes) to High(VersionCodes) do
      begin
        Versions[I] := TVersion.Create(AModel.CustomerCode + ModelCode + VersionCodes[I]);
        Versions[I].ModelCode := ModelCode;
        Versions[I].CustomerCode := AModel.CustomerCode;
        Versions[I].IsTwin := I > 0;
        if Versions[I].IsTwin then
          Versions[I].TwinOfCode := Versions[0].Code;
        AModel.AddVersion(Versions[I]);
      end;

      MainVersion := Versions[0];
      VersionText := VersionCodes[0];

      while (DimeSheet.readStr(DimeRow, Integer(dcVersione)) <> '') and
        SameText(VersionText, DimeSheet.readStr(DimeRow, Integer(dcVersione))) do
      begin
        OriginalCode := DimeSheet.readStr(DimeRow, Integer(dcCodice));
        Item := MainVersion.FindItemByOriginalPartCode(OriginalCode);

        if Assigned(Item) then
          Item.Quantity := Item.Quantity + DimeSheet.readNum(DimeRow, Integer(dcQta))
        else
        begin
          Item := TAssemblyItem.Create;
          Item.Quantity := DimeSheet.readNum(DimeRow, Integer(dcQta));
          Part := AModel.FindPartByOriginalCode(OriginalCode);

          if not Assigned(Part) then
          begin
            Part := TPart.Create;
            Part.Kind := pkShaped;
            Part.OriginalCode := OriginalCode;
            Part.ElementCode := DimeSheet.readStr(DimeRow, Integer(dcElem));
            Part.Description := DimeSheet.readStr(DimeRow, Integer(dcElem));
            Material := ReadMaterial(
              DimeSheet.readStr(DimeRow, Integer(dcMateriale)));
            Part.Material := Material;
            Part.Thickness := NormalizeThickness(Material, DimeSheet.readNum(DimeRow, Integer(dcSpessore)));
            Part.Area := DimeSheet.readNum(DimeRow, Integer(dcArea)) / 1000000;
            Part.Perimeter := DimeSheet.readNum(DimeRow, Integer(dcPerimetro)) / 1000;
            Part.DxfFile := IncludeTrailingPathDelimiter(DxfFolder) + Part.OriginalCode + '.dxf';
            Part.CustomerCode := AModel.CustomerCode;
            Part.ModelCode := ModelCode;
            Part.RequiresPdfDrilling := ContainsText(
              DimeSheet.readStr(DimeRow, Integer(dcLavorazioni)), 'FORATURA');
            Part.WorkPhase1Code := '01';
            AModel.AddPart(Part);
          end;

          Item.Part := Part;
          for I := Low(Versions) to High(Versions) do
            Versions[I].AddItem(Item);
        end;

        Inc(DimeRow);
      end;

      while (PanelSheet.readStr(PanelRow, Integer(pcVersione)) <> '') and
        SameText(VersionText, PanelSheet.readStr(PanelRow, Integer(pcVersione))) do
      begin
        OriginalCode := PanelSheet.readStr(PanelRow, Integer(pcCodice));
        Item := MainVersion.FindItemByOriginalPartCode(OriginalCode);

        if Assigned(Item) then
        begin
          if Item.Part.DxfFile <> '' then
          begin
            Item.Part.Length := PanelSheet.readNum(PanelRow, Integer(pcDx));
            Item.Part.Width := PanelSheet.readNum(PanelRow, Integer(pcDy));
          end
          else
            Item.Quantity := Item.Quantity + PanelSheet.readNum(PanelRow, Integer(pcQta));
        end
        else
        begin
          Item := TAssemblyItem.Create;
          Item.Quantity := PanelSheet.readNum(PanelRow, Integer(pcQta));
          Part := AModel.FindPartByOriginalCode(OriginalCode);

          if not Assigned(Part) then
          begin
            Part := TPart.Create;
            Part.Kind := pkPanel;
            Part.OriginalCode := OriginalCode;
            Part.ElementCode := PanelSheet.readStr(PanelRow, Integer(pcElemento));
            Part.Description := PanelSheet.readStr(PanelRow, Integer(pcElemento));
            Material := ReadMaterial(
              PanelSheet.readStr(PanelRow, Integer(pcMateriale)));
            Part.Material := Material;
            Part.Thickness := NormalizeThickness(Material, PanelSheet.readNum(PanelRow, Integer(pcDz)));
            Part.Length := PanelSheet.readNum(PanelRow, Integer(pcDx));
            Part.Width := PanelSheet.readNum(PanelRow, Integer(pcDy));
            Part.Area := Part.Length * 0.001 * Part.Width * 0.001;
            Part.Perimeter := (Part.Length + Part.Width) * 2 * 0.001;
            Part.CustomerCode := AModel.CustomerCode;
            Part.ModelCode := ModelCode;
            Part.RequiresPdfDrilling := ContainsText(
              PanelSheet.readStr(PanelRow, Integer(pcLavorazioni)), 'FORATURA');
            if SameText(Part.Material, 'abete') or SameText(Part.Material, 'faggio') then
              Part.WorkPhase1Code := '03'
            else
              Part.WorkPhase1Code := '02';
            AModel.AddPart(Part);
          end;

          Item.Part := Part;
          for I := Low(Versions) to High(Versions) do
            Versions[I].AddItem(Item);
        end;

        Inc(PanelRow);
      end;

      Inc(InfoRow);
    end;

    if Assigned(WorkSheet) then
    begin
      WorkRow := 1;
      while WorkSheet.readStr(WorkRow, 0) <> '' do
      begin
        Part := AModel.FindPartByOriginalCode(WorkSheet.readStr(WorkRow, 0));
        if Assigned(Part) then
        begin
          WorkNote := Trim(WorkSheet.readStr(WorkRow, 2) + ' ' + WorkSheet.readStr(WorkRow, 3));
          if ContainsText(WorkNote, 'FRESATURA') or ContainsText(WorkNote, 'FRESARE') then
            WorkCode := '04'
          else
            WorkCode := '09';

          Part.AddWorkPhase(WorkCode, WorkNote, '');
          if Part.ExtraMachining = '' then
          begin
            Part.ExtraMachiningCode := WorkCode;
            Part.ExtraMachining := WorkNote;
          end;
        end;
        Inc(WorkRow);
      end;
    end;

    AModel.SortPartsByMaterial;
    for I := 0 to AModel.VersionCount - 1 do
      AModel.Versions[I].SortItemsByMaterial;
  finally
    ComponentsSheet.Free;
    WorkSheet.Free;
    HardwareSheet.Free;
    PanelSheet.Free;
    DimeSheet.Free;
    InfoSheet.Free;
    Book.Free;
  end;
end;

end.
