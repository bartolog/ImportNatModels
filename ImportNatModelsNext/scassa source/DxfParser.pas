unit DxfParser;

interface

uses
  System.SysUtils,
  System.Classes,
  System.Generics.Collections;

type
  TDxfEntityType = (detUnknown, detLine, detArc, detText, detMText, detAttrib, detAttDef);

  TDxfPoint = record
    X: Double;
    Y: Double;
    class function Create(AX, AY: Double): TDxfPoint; static;
  end;

  TDxfEntity = class
  private
    FEntityType: TDxfEntityType;
    FRawLines: TArray<string>;
    FLayer: string;
    FStartLine: Integer;
    FEndLine: Integer;
    FDeleted: Boolean;
  public
    constructor Create(AEntityType: TDxfEntityType; const ARawLines: TArray<string>);

    property EntityType: TDxfEntityType read FEntityType;
    property RawLines: TArray<string> read FRawLines write FRawLines;
    property Layer: string read FLayer write FLayer;
    property StartLine: Integer read FStartLine write FStartLine;
    property EndLine: Integer read FEndLine write FEndLine;
    property Deleted: Boolean read FDeleted write FDeleted;

    function CodeValue(const Code: string; const Default: string = ''): string;
    function CodeValueFloat(const Code: string; const Default: Double = 0): Double;
  end;

  TDxfLine = class(TDxfEntity)
  public
    function P1: TDxfPoint;
    function P2: TDxfPoint;
  end;

  TDxfArc = class(TDxfEntity)
  public
    function Center: TDxfPoint;
    function Radius: Double;
    function StartAngle: Double;
    function EndAngle: Double;
  end;

  TDxfText = class(TDxfEntity)
  public
    function Text: string;
    function InsertPoint: TDxfPoint;
    function Rotation: Double;
  end;

  TDxfEntityClass = class of TDxfEntity;

  TDxfDocument = class
  private
    FLines: TStringList;
    FEntities: TObjectList<TDxfEntity>;

    class function EntityTypeFromName(const S: string): TDxfEntityType; static;
    class function EntityClass(AType: TDxfEntityType): TDxfEntityClass; static;

    procedure ParseEntities;
  public
    constructor Create;
    destructor Destroy; override;

    class function LoadFromFile(const FileName: string): TDxfDocument; static;

    procedure SaveToFile(const FileName: string);
    procedure RemoveDeletedEntities;

    function Entities: TObjectList<TDxfEntity>;
    function EntitiesByLayer(const LayerName: string): TArray<TDxfEntity>;
    function ContainsText(const TextValue: string): Boolean;

    property RawLines: TStringList read FLines;
  end;

function DxfSameText(const A, B: string): Boolean;
function RoundToTol(const V, Tol: Double): Double;

implementation

function DxfSameText(const A, B: string): Boolean;
begin
  Result := System.SysUtils.SameText(A, B);
end;

function RoundToTol(const V, Tol: Double): Double;
begin
  if Tol <= 0 then
    Exit(V);
  Result := Round(V / Tol) * Tol;
end;

{ TDxfPoint }

class function TDxfPoint.Create(AX, AY: Double): TDxfPoint;
begin
  Result.X := AX;
  Result.Y := AY;
end;

{ TDxfEntity }

constructor TDxfEntity.Create(AEntityType: TDxfEntityType; const ARawLines: TArray<string>);
begin
  inherited Create;
  FEntityType := AEntityType;
  FRawLines := ARawLines;
  FLayer := CodeValue('8');
end;

function TDxfEntity.CodeValue(const Code: string; const Default: string): string;
var
  I: Integer;
begin
  Result := Default;
  I := 0;
  while I < Length(FRawLines) - 1 do
  begin
    if Trim(FRawLines[I]) = Code then
      Exit(Trim(FRawLines[I + 1]));
    Inc(I, 2);
  end;
end;

function TDxfEntity.CodeValueFloat(const Code: string; const Default: Double): Double;
var
  S: string;
  FS: TFormatSettings;
begin
  S := CodeValue(Code, '');
  if S = '' then
    Exit(Default);

  FS := TFormatSettings.Create('en-US');
  if not TryStrToFloat(S, Result, FS) then
    Result := Default;
end;

{ TDxfLine }

function TDxfLine.P1: TDxfPoint;
begin
  Result := TDxfPoint.Create(CodeValueFloat('10'), CodeValueFloat('20'));
end;

function TDxfLine.P2: TDxfPoint;
begin
  Result := TDxfPoint.Create(CodeValueFloat('11'), CodeValueFloat('21'));
end;

{ TDxfArc }

function TDxfArc.Center: TDxfPoint;
begin
  Result := TDxfPoint.Create(CodeValueFloat('10'), CodeValueFloat('20'));
end;

function TDxfArc.Radius: Double;
begin
  Result := CodeValueFloat('40');
end;

function TDxfArc.StartAngle: Double;
begin
  Result := CodeValueFloat('50');
end;

function TDxfArc.EndAngle: Double;
begin
  Result := CodeValueFloat('51');
end;

{ TDxfText }

function TDxfText.Text: string;
begin
  Result := CodeValue('1');
end;

function TDxfText.InsertPoint: TDxfPoint;
begin
  Result := TDxfPoint.Create(CodeValueFloat('10'), CodeValueFloat('20'));
end;

function TDxfText.Rotation: Double;
begin
  Result := CodeValueFloat('50');
end;

{ TDxfDocument }

constructor TDxfDocument.Create;
begin
  inherited;
  FLines := TStringList.Create;
  FEntities := TObjectList<TDxfEntity>.Create(True);
end;

destructor TDxfDocument.Destroy;
begin
  FEntities.Free;
  FLines.Free;
  inherited;
end;

class function TDxfDocument.EntityTypeFromName(const S: string): TDxfEntityType;
begin
  if DxfSameText(S, 'LINE') then Exit(detLine);
  if DxfSameText(S, 'ARC') then Exit(detArc);
  if DxfSameText(S, 'TEXT') then Exit(detText);
  if DxfSameText(S, 'MTEXT') then Exit(detMText);
  if DxfSameText(S, 'ATTRIB') then Exit(detAttrib);
  if DxfSameText(S, 'ATTDEF') then Exit(detAttDef);
  Result := detUnknown;
end;

class function TDxfDocument.EntityClass(AType: TDxfEntityType): TDxfEntityClass;
begin
  case AType of
    detLine: Result := TDxfLine;
    detArc: Result := TDxfArc;
    detText, detMText, detAttrib, detAttDef: Result := TDxfText;
  else
    Result := TDxfEntity;
  end;
end;

class function TDxfDocument.LoadFromFile(const FileName: string): TDxfDocument;
begin
  Result := TDxfDocument.Create;
  try
    Result.RawLines.LoadFromFile(FileName, TEncoding.Default);
    Result.ParseEntities;
  except
    Result.Free;
    raise;
  end;
end;

procedure TDxfDocument.ParseEntities;
var
  I, J, K: Integer;
  EType: TDxfEntityType;
  EntityName: string;
  Raw: TArray<string>;
  Ent: TDxfEntity;
  InEntities: Boolean;
begin
  FEntities.Clear;
  InEntities := False;
  I := 0;

  while I < FLines.Count - 1 do
  begin
    if (Trim(FLines[I]) = '0') and DxfSameText(Trim(FLines[I + 1]), 'SECTION') then
    begin
      if (I + 3 < FLines.Count) and
         (Trim(FLines[I + 2]) = '2') and
         DxfSameText(Trim(FLines[I + 3]), 'ENTITIES') then
      begin
        InEntities := True;
        Inc(I, 4);
        Continue;
      end;
    end;

    if InEntities and (Trim(FLines[I]) = '0') and DxfSameText(Trim(FLines[I + 1]), 'ENDSEC') then
      Break;

    if InEntities and (Trim(FLines[I]) = '0') then
    begin
      EntityName := Trim(FLines[I + 1]);
      EType := EntityTypeFromName(EntityName);

      if EntityName <> '' then
      begin
        J := I + 2;
        while J < FLines.Count - 1 do
        begin
          if Trim(FLines[J]) = '0' then Break;
          Inc(J, 2);
        end;

        SetLength(Raw, J - I);
        for K := I to J - 1 do
          Raw[K - I] := FLines[K];

        Ent := EntityClass(EType).Create(EType, Raw);
        Ent.StartLine := I;
        Ent.EndLine := J;
        FEntities.Add(Ent);

        I := J;
        Continue;
      end;
    end;

    Inc(I);
  end;
end;

procedure TDxfDocument.SaveToFile(const FileName: string);
begin
  RemoveDeletedEntities;
  FLines.SaveToFile(FileName, TEncoding.Default);
end;

procedure TDxfDocument.RemoveDeletedEntities;
var
  I, J: Integer;
  Ent: TDxfEntity;
begin
  for I := FEntities.Count - 1 downto 0 do
  begin
    Ent := FEntities[I];
    if Ent.Deleted then
      for J := Ent.EndLine - 1 downto Ent.StartLine do
        FLines.Delete(J);
  end;

  ParseEntities;
end;

function TDxfDocument.Entities: TObjectList<TDxfEntity>;
begin
  Result := FEntities;
end;

function TDxfDocument.EntitiesByLayer(const LayerName: string): TArray<TDxfEntity>;
var
  Ent: TDxfEntity;
  L: TList<TDxfEntity>;
begin
  L := TList<TDxfEntity>.Create;
  try
    for Ent in FEntities do
      if DxfSameText(Ent.Layer, LayerName) then
        L.Add(Ent);
    Result := L.ToArray;
  finally
    L.Free;
  end;
end;

function TDxfDocument.ContainsText(const TextValue: string): Boolean;
var
  Ent: TDxfEntity;
begin
  Result := False;

  for Ent in FEntities do
    if (Ent is TDxfText) and
       (Pos(UpperCase(TextValue), UpperCase(TDxfText(Ent).Text)) > 0) then
      Exit(True);
end;

end.
