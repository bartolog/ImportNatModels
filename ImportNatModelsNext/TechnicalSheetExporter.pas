unit TechnicalSheetExporter;

interface

uses
  System.Classes,
  ModelTypes;

type
  TTechnicalSheetExporter = class
  public
    procedure ExportModel(AModel: TModel; const OutputFolder: string; Log: TStrings);
  end;

implementation

uses
  System.SysUtils,
  System.Character,
  System.IOUtils,
  LibXL;

function CountRowsForMaterial(Version: TVersion; const Material: string): Integer;
var
  I: Integer;
  Item: TAssemblyItem;
begin
  Result := 0;
  for I := 0 to Version.ItemCount - 1 do
  begin
    Item := Version.Items[I];
    if (Item.Part.AlphaCamFile = '') and SameText(Item.Part.Material, Material) then
      Inc(Result);
  end;
end;

function ExcelRangeName(const Material, VersionTitle: string): string;
var
  C: Char;
begin
  Result := '';
  for C in Material + '_' + VersionTitle do
  begin
    if C.IsLetterOrDigit or (C = '_') then
      Result := Result + C
    else
      Result := Result + '_';
  end;
end;

procedure TTechnicalSheetExporter.ExportModel(AModel: TModel; const OutputFolder: string; Log: TStrings);
var
  Book: TBook;
  Sheet: TSheet;
  HeaderFont: LibXL.TFont;
  HeaderFormat: TFormat;
  Version: TVersion;
  Item: TAssemblyItem;
  Part: TPart;
  I: Integer;
  J: Integer;
  Row: Integer;
  Col: Integer;
  Material: string;
  VersionTitle: string;
  TwinCodes: string;
  FileName: string;
  Description: string;
  MaterialRowCount: Integer;
  NamedRange: string;
begin
  if AModel.PartCount = 0 then
    raise Exception.Create('Il modello non e stato caricato.');
  if OutputFolder = '' then
    raise Exception.Create('Cartella output non impostata.');

  ForceDirectories(OutputFolder);
  FileName := TPath.Combine(OutputFolder, 'Nat' + AModel.Name + '.xlsx');

  Book := TXmlBook.Create;
  try
    Book.setKey('Roentgen', 'windows-2f292d0502caea0f69b66e64a3k4o6ef');

    HeaderFont := Book.addFont;
    HeaderFont.size := 12;
    HeaderFont.Name := 'Arial';
    HeaderFont.bold := True;

    HeaderFormat := Book.addFormat;
    HeaderFormat.alignH := ALIGNH_CENTER;
    HeaderFormat.setBorder(BORDERSTYLE_THIN);
    HeaderFormat.setBorderColor(COLOR_BLACK);
    HeaderFormat.Font := HeaderFont;

    Sheet := Book.addSheet(PAnsiChar(AnsiString(AModel.Name)));
    Sheet.writeStr(0, 3, PAnsiChar(AnsiString('Scheda Tecnica NATUZZI mod.' + AModel.Name)), HeaderFormat);

    Col := 1;
    for I := 0 to AModel.VersionCount - 1 do
    begin
      Version := AModel.Versions[I];
      if Version.IsTwin then
        Continue;

      Version.SortItemsByMaterial;
      Row := 2;
      TwinCodes := AModel.TwinVersionShortCodes(Version.Code);
      if TwinCodes <> '' then
        VersionTitle := Version.ShortCode + '_' + TwinCodes
      else
        VersionTitle := Version.ShortCode;

      Sheet.writeStr(Row, Col, PAnsiChar(AnsiString(VersionTitle)), HeaderFormat);
      Sheet.setMerge(Row, Row, Col, Col + 3);
      Inc(Row);

      Material := '';
      for J := 0 to Version.ItemCount - 1 do
      begin
        Item := Version.Items[J];
        Part := Item.Part;
        if Part.AlphaCamFile <> '' then
          Continue;

        if not SameText(Material, Part.Material) then
        begin
          Material := Part.Material;
          Sheet.writeStr(Row, Col, PAnsiChar(AnsiString(Material)), HeaderFormat);
          Sheet.setMerge(Row, Row, Col, Col + 3);
          Inc(Row);

          MaterialRowCount := CountRowsForMaterial(Version, Material);
          if MaterialRowCount > 0 then
          begin
            NamedRange := ExcelRangeName(Material, VersionTitle);
            Sheet.setNamedRange(PAnsiChar(AnsiString(NamedRange)),
              Row, Row + MaterialRowCount - 1, Col, Col + 2);
          end;
        end;

        Sheet.writeNum(Row, Col, Item.Quantity);
        Sheet.writeNum(Row, Col + 1, 0);
        Description := Format('%.1fX%.1fX%.1fX%s ',
          [Part.Length / 10, Part.Width / 10, Part.Thickness / 10,
           Part.Description + ' ' + Part.ExtraWorkDescription]);
        Sheet.writeStr(Row, Col + 2, PAnsiChar(AnsiString(Description)));
        Inc(Row);
      end;

      Inc(Col, 7);
    end;

    Book.save(PAnsiChar(AnsiString(FileName)));
    Log.Add('Scheda tecnica salvata: ' + FileName);
  finally
    Book.Free;
  end;
end;

end.
