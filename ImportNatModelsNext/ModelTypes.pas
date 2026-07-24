unit ModelTypes;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  System.Generics.Defaults;

type
  TPartKind = (pkShaped, pkPanel);

  TWorkPhase = class
    FCode : string;
    FNote : string;
    FQuote : string;

    public
    property Code: string read FCode write FCode;
    property Note: string read FNote write FNote;
    property Quote: string read FQuote write FQuote;
  end;

  TPart = class
  private
    FDescription: string;
    function GetDescription: string;
    function GetFasi : string;
  public



    Code: string;
    OriginalCode: string;
    ElementCode: string;
    CustomerCode: string;
    ModelCode: string;
    Material: string;
    Thickness: Double;
    Length: Double;
    Width: Double;
    Area: Double;
    Perimeter: Double;
    DxfFile: string;
    AlphaCamFile: string;
    Tag: Integer;
    IdParte: Integer;
    WorkPhase1Code: string;
    WorkNotes: string;
    WorkPhase2Code: string;
    WorkNotes2: string;
    ExtraMachiningCode: string;
    ExtraMachining: string;
    ExtraMachiningQuote: string;
    RequiresPdfDrilling: Boolean;
    Existing: Boolean;
    Kind: TPartKind;

    WorkPhases : TObjectList<TWorkPhase>;

    property Description: string read GetDescription write FDescription;

      constructor Create;

    destructor  Destroy; override;
    procedure AddWorkPhase(const ACode, ANote, AQuote: string);
    function ExtraWorkDescription: string;

  end;

  TAssemblyItem = class
  public
    Part: TPart;
    Quantity: Double;
  end;

  TVersion = class
  private
    FItems: TObjectList<TAssemblyItem>;
    function GetItem(Index: Integer): TAssemblyItem;
  public
    Code: string;
    OriginalCode: string;
    Description: string;
    Seats: Byte;
    CustomerCode: string;
    ModelCode: string;
    FustoId: Integer;
    IsTwin: Boolean;
    TwinOfCode: string;
    Existing: Boolean;

    constructor Create(const ACode: string);
    destructor Destroy; override;

    function ShortCode: string;
    function ItemCount: Integer;
    function FindItemByOriginalPartCode(const AOriginalCode: string): TAssemblyItem;
    procedure AddItem(AItem: TAssemblyItem);
    procedure SortItemsByMaterial;

    property Items[Index: Integer]: TAssemblyItem read GetItem;
  end;

  TModel = class
  private
    FParts: TObjectList<TPart>;
    FVersions: TObjectList<TVersion>;
    function GetPart(Index: Integer): TPart;
    function GetVersion(Index: Integer): TVersion;
    procedure RenumberParts;
  public
    Name: string;
    CustomerCode: string;

    constructor Create;
    destructor Destroy; override;

    procedure Clear;
    procedure AddPart(APart: TPart);
    procedure AddVersion(AVersion: TVersion);
    function PartCount: Integer;
    function VersionCount: Integer;
    function FindPartByOriginalCode(const AOriginalCode: string): TPart;
    function HasPart(const AOriginalCode: string): Boolean;
    procedure SortPartsByMaterial;
    function TwinVersionShortCodes(const AMainVersionCode: string): string;

    property Parts[Index: Integer]: TPart read GetPart;
    property Versions[Index: Integer]: TVersion read GetVersion;
  end;

implementation

uses
  System.StrUtils;

function ComparePartsByMaterial(const Left, Right: TPart): Integer;
begin
  Result := CompareText(Left.Material, Right.Material);
  if Result <> 0 then
    Exit;

  if Left.Thickness > Right.Thickness then
    Result := 1
  else if Left.Thickness < Right.Thickness then
    Result := -1
  else
    Result := 0;
end;

{ TPart }

constructor TPart.Create;
begin
    WorkPhases := TObjectList<TWorkPhase>.Create(true)
end;

destructor TPart.Destroy;
begin
  WorkPhases.Free;
  inherited;
end;

procedure TPart.AddWorkPhase(const ACode, ANote, AQuote: string);
var
  Phase: TWorkPhase;
  MergedQuote: string;

  function ContainsQuote(const ExistingQuotes, NewQuote: string): Boolean;
  begin
    if Trim(NewQuote) = '' then
      Exit(True);
    Result := ContainsText(
      StringReplace(ExistingQuotes, ';', '', [rfReplaceAll]),
      StringReplace(Trim(NewQuote), ';', '', [rfReplaceAll]));
  end;

  procedure MergeQuote(var ExistingQuotes: string; const NewQuote: string);
  var
    Items: TArray<string>;
    Item: string;
    CleanItem: string;
  begin
    if Trim(NewQuote) = '' then
      Exit;

    Items := NewQuote.Split([';']);
    for Item in Items do
    begin
      CleanItem := Trim(Item);
      if (CleanItem = '') or ContainsQuote(ExistingQuotes, CleanItem) then
        Continue;

      ExistingQuotes := ExistingQuotes + CleanItem;
    end;
    ExistingQuotes := StringReplace(ExistingQuotes, ';', '', [rfReplaceAll]);
  end;
begin
  if Trim(ACode) = '' then
    Exit;

  for Phase in WorkPhases do
    if SameText(Phase.Code, ACode) then
    begin
      if (Trim(ANote) <> '') and
        ((Trim(Phase.Note) = '') or
         ((Pos('_2LATI', UpperCase(Phase.Note)) = 0) and (Pos('_2LATI', UpperCase(ANote)) > 0))) then
        Phase.Note := ANote;
      MergedQuote := Phase.Quote;
      MergeQuote(MergedQuote, AQuote);
      Phase.Quote := MergedQuote;
      Exit;
    end;

  Phase := TWorkPhase.Create;
  Phase.Code := ACode;
  Phase.Note := ANote;
  Phase.Quote := AQuote;
  WorkPhases.Add(Phase);
end;

function TPart.ExtraWorkDescription: string;
var
  Phase: TWorkPhase;
begin
  Result := '';
  for Phase in WorkPhases do
    if Trim(Phase.Note) <> '' then
    begin
      if Result <> '' then
        Result := Result + ' ';
      Result := Result + Trim(Phase.Note);
    end;

  if (Result = '') and (Trim(ExtraMachining) <> '') then
    Result := Trim(ExtraMachining);
end;

Function TPart.GetDescription: string;
var
  First: string;
begin
  Result := FDescription;
  First := UpperCase(Copy(FDescription, 1, 1));

  if First = 'B' then Result := 'BRACCIO';
  if First = 'C' then Result := 'CASSONE';
  if First = 'D' then Result := 'SPALLIERA RCL';
  if First = 'F' then Result := 'FONDO';
  if First = 'O' then Result := 'ORECCHIO';
  if First = 'S' then Result := 'SPALLIERA';
  if First = 'T' then Result := 'TELAIO RCL';
end;

function TPart.GetFasi: string;
begin
   result := format('%s : %s; %s : %s; %s : %s ',[WorkPhase1Code, WorkNotes,WorkPhase2Code, WorkNotes2, ExtraMachiningCode, ExtraMachiningQuote])
end;

{ TVersion }

constructor TVersion.Create(const ACode: string);
begin
  inherited Create;
  Code := ACode;
  OriginalCode := ACode;
  FItems := TObjectList<TAssemblyItem>.Create(False);
end;

destructor TVersion.Destroy;
begin
  if not IsTwin then
    FItems.OwnsObjects := True;
  FItems.Free;
  inherited;
end;

procedure TVersion.AddItem(AItem: TAssemblyItem);
begin
  FItems.Add(AItem);
end;

function TVersion.FindItemByOriginalPartCode(const AOriginalCode: string): TAssemblyItem;
var
  Item: TAssemblyItem;
begin
  Result := nil;
  for Item in FItems do
    if SameText(Item.Part.OriginalCode, AOriginalCode) then
      Exit(Item);
end;

function TVersion.GetItem(Index: Integer): TAssemblyItem;
begin
  Result := FItems[Index];
end;

function TVersion.ItemCount: Integer;
begin
  Result := FItems.Count;
end;

function TVersion.ShortCode: string;
begin
  Result := Copy(Code, 8, 3);
end;

procedure TVersion.SortItemsByMaterial;
begin
  FItems.Sort(TComparer<TAssemblyItem>.Construct(
    function(const Left, Right: TAssemblyItem): Integer
    begin
      Result := CompareText(Left.Part.Material, Right.Part.Material);
    end));
end;

{ TModel }

constructor TModel.Create;
begin
  inherited;
  CustomerCode := '101';
  FParts := TObjectList<TPart>.Create(True);
  FVersions := TObjectList<TVersion>.Create(True);
end;

destructor TModel.Destroy;
begin
  FVersions.Free;
  FParts.Free;
  inherited;
end;

procedure TModel.AddPart(APart: TPart);
begin
  FParts.Add(APart);
end;

procedure TModel.AddVersion(AVersion: TVersion);
begin
  FVersions.Add(AVersion);
end;

procedure TModel.Clear;
begin
  FVersions.Clear;
  FParts.Clear;
end;

function TModel.FindPartByOriginalCode(const AOriginalCode: string): TPart;
var
  Part: TPart;
begin
  Result := nil;
  for Part in FParts do
    if SameText(Part.OriginalCode, AOriginalCode) then
      Exit(Part);
end;

function TModel.GetPart(Index: Integer): TPart;
begin
  Result := FParts[Index];
end;

function TModel.GetVersion(Index: Integer): TVersion;
begin
  Result := FVersions[Index];
end;

function TModel.HasPart(const AOriginalCode: string): Boolean;
begin
  Result := FindPartByOriginalCode(AOriginalCode) <> nil;
end;

function TModel.PartCount: Integer;
begin
  Result := FParts.Count;
end;

procedure TModel.RenumberParts;
var
  I: Integer;
  ShapedTag: Integer;
  PanelTag: Integer;
  Part: TPart;
begin
  ShapedTag := 0;
  PanelTag := 499;

  for I := 0 to FParts.Count - 1 do
  begin
    Part := FParts[I];
    if Part.Kind = pkShaped then
    begin
      Inc(ShapedTag);
      Part.Tag := ShapedTag;
      Part.Code := Name + '_' + ShapedTag.ToString;
      Part.AlphaCamFile := '\Nat' + Name + '\' + Part.Material + '\' + Part.Code + '.ard';
    end
    else
    begin
      Inc(PanelTag);
      Part.Tag := PanelTag;
      Part.Code := Name + '_' + PanelTag.ToString;
    end;
  end;
end;

procedure TModel.SortPartsByMaterial;
begin
  FParts.Sort(TComparer<TPart>.Construct(ComparePartsByMaterial));
  RenumberParts;
end;

function TModel.TwinVersionShortCodes(const AMainVersionCode: string): string;
var
  Version: TVersion;
begin
  Result := '';
  for Version in FVersions do
    if SameText(Version.TwinOfCode, AMainVersionCode) then
      Result := Result + Version.ShortCode + ' ';
  Result := Trim(Result);
end;

function TModel.VersionCount: Integer;
begin
  Result := FVersions.Count;
end;

end.
