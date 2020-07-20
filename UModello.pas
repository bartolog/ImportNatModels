unit UModello;

interface

uses
  System.Generics.Collections;

type

  TParte = class(TObject)
  private
    FCodice: string;
    FDescrizione: string;
    FMateriale: string;
    FSpessore: Double;
    FCodiceOriginale: string;
    FLx: Double;
    FLy: Double;
    FArea: Double;
    FPerimetro: Double;
    FDxffile: string;
    FAlphaFile: string;
    FCodiceCliente: string;
    FModello: string;
    FTag: Integer;
    FIdParte: Integer;
    FLavorazioni: string;
    FCodLavFase1: string;
    FNotaLav: string;
    FEsistente: Boolean;

    function GetDescrizione: string;

    { private declarations }
  protected
    { protected declarations }
  public
    { public declarations }

  published
    { published declarations }
    property CodiceCliente: string read FCodiceCliente write FCodiceCliente;
    property Codice: string read FCodice write FCodice;
    property CodiceOriginale: string read FCodiceOriginale
      write FCodiceOriginale;
    property Descrizione: string read GetDescrizione write FDescrizione;
    property Materiale: string read FMateriale write FMateriale;
    property Spessore: Double read FSpessore write FSpessore;
    property Lx: Double read FLx write FLx;
    property Ly: Double read FLy write FLy;
    property Area: Double read FArea write FArea;
    property Perimetro: Double read FPerimetro write FPerimetro;
    property Dxffile: string read FDxffile write FDxffile;
    property AlphaFile: string read FAlphaFile write FAlphaFile;
    property Modello: string read FModello write FModello;
    property Tag: Integer read FTag write FTag;
    property IdParte: Integer read FIdParte write FIdParte;
    property Lavorazioni: string read FLavorazioni write FLavorazioni;
    property CodLavFase1: string read FCodLavFase1 write FCodLavFase1;
    property NotaLav: string read FNotaLav write FNotaLav;
    property Esistente: Boolean read FEsistente write FEsistente;

  end;

  Taggancio = class
  public
    Parte: TParte;
    Qta: Double;
    // destructor Destroy; override;
  end;

  TTipoContaMateriale = (cmSagomati, cmNonSagomati, cmTutti);

  TListaParti = TArray<TParte>;

  TAgganci = TArray<Taggancio>;

  TVersione = class(TObject)
  private
    FCodice: string;
    FDescrizione: string;
    FSedute: Byte;
    FAgganci: TAgganci;
    FContaAgganci: Integer;
    FCodiceCliente: string;
    FModello: string;
    FIdFusto: Integer;
    FGemello: Boolean;
    FGemmelloDi: string;

    function GetAggancio(index: Integer): Taggancio;
    procedure SetAggancio(index: Integer; aParte: Taggancio);
    function CodVersShort: string;

  public
    property Agganci[index: Integer]: Taggancio read GetAggancio
      write SetAggancio;
    constructor Create(Codice: string);
    destructor Destroy; override;
    procedure Aggiungi_Aggancio(a: Taggancio);
    function GetAggancioByCodiceParte(aCodiceOriginale: string): Taggancio;
    procedure OrinaxMateriale;
    function ContaxMateriale(aMateriale: string;
      tipo: TTipoContaMateriale): Integer;

  published
    property Codice: string read FCodice write FCodice;
    property Descrizione: string read FDescrizione write FDescrizione;
    property Sedute: Byte read FSedute write FSedute;
    property ContaAgganci: Integer read FContaAgganci;
    property CodiceCliente: string read FCodiceCliente write FCodiceCliente;
    property Modello: string read FModello write FModello;
    property IdFusto: Integer read FIdFusto write FIdFusto;
    property Gemello: Boolean read FGemello write FGemello default False;
    property CodiceVersione: string read CodVersShort;
    property GemmelloDi: string read FGemmelloDi write FGemmelloDi;

  end;

  TComparerFunction = function(L, R: TParte): Integer;

  TListaVersioni = TArray<TVersione>;

  TModello = class(TObject)

  private
    FNome: string;
    FVersioni: TListaVersioni;
    FParti: TListaParti;
    FContaParti: Integer;
    FContaVersioni: Integer;

    Function GetVersione(index: Integer): TVersione;
    Procedure SetVersione(index: Integer; aVersione: TVersione);
    Function GetParte(index: Integer): TParte;
    Procedure SetParte(index: Integer; aParte: TParte);
    Procedure RinumeraParti;

  protected

  public

    property Versioni[index: Integer]: TVersione read GetVersione
      write SetVersione;
    property Parti[index: Integer]: TParte read GetParte write SetParte;

    function GetVersioniGemelle(aVersione: string): string;

    function IsThereThisPart(aCodiceOriginale: string): Boolean;
    function GetPartByCodiceOriginale(aOriginaCode: string): TParte;
    procedure AddPart(aPart: TParte);
    procedure EliminaTutto;
    Procedure OrdinaParti(c: TComparerFunction);
    procedure OrdinaPartiXMateriale;

    constructor Create;
    destructor Destroy; override;

  published

    property Nome: string read FNome write FNome;
    property ContaParti: Integer read FContaParti;
    property ContaVersioni: Integer read FContaVersioni;

  end;

var
  Modello: TModello;

implementation

uses
  System.SysUtils;

Function ConfronatMaterialeParti(p1, p2: TParte): Integer;
var
  R: Double;
begin

  Result := CompareText(p1.FMateriale, p2.FMateriale);
  if Result = 0 then
  begin
    R := p1.Spessore - p2.Spessore;

    if R > 0 then
      Result := 1
    else if R < 0 then
      Result := -1;

  end;

end;

function ValidateObj(Obj: TObject): Pointer;
// see { Virtual method table entries } in System.pas
begin
  Result := Obj;
  if Assigned(Result) then
    try
      if Pointer(PPointer(Obj)^) <>
        Pointer(Pointer(Cardinal(PPointer(Obj)^) + Cardinal(vmtSelfPtr))^) then
        // object not valid anymore
        Result := nil;
    except
      Result := nil;
    end;
end;

{ TVersione }

{ TVersione }

procedure TVersione.Aggiungi_Aggancio(a: Taggancio);
begin

  SetAggancio(FContaAgganci, a);
  inc(FContaAgganci);
end;

function TVersione.CodVersShort: string;
begin
  Result := Copy(FCodice, 8, 3);
end;

function TVersione.ContaxMateriale(aMateriale: string;
  tipo: TTipoContaMateriale): Integer;
var
  i: Integer;
  v: Integer;
begin
  Result := 0;
  for i := 0 to ContaAgganci - 1 do
  begin
    with FAgganci[i].Parte do
    begin

      v := CompareText(FAgganci[i].Parte.Materiale, aMateriale);
      if (v = 0) then
      begin
        case tipo of
          cmTutti:
            inc(Result);
          cmSagomati:
            if AlphaFile <> '' then
              inc(Result);
          cmNonSagomati:
            if AlphaFile = '' then
              inc(Result);
        end;

      end;
    end;

  end;

end;

constructor TVersione.Create(Codice: string);
begin
  inherited Create;
  FContaAgganci := 0;
  SetLength(FAgganci, 20);
  FCodice := Codice

end;

destructor TVersione.Destroy;
var
  i: Integer;
begin

  if not Self.Gemello then
    for i := Low(FAgganci) to High(FAgganci) do
      FAgganci[i].Free;

  inherited;
end;

function TVersione.GetAggancio(index: Integer): Taggancio;
begin

  Result := nil;
  if (index >= 0) and (index < FContaAgganci) then
    Result := FAgganci[index];
end;

function TVersione.GetAggancioByCodiceParte(aCodiceOriginale: string)
  : Taggancio;
var
  i: Integer;
begin
  Result := nil;
  for i := 0 to ContaAgganci - 1 do
    if (CompareText(FAgganci[i].Parte.CodiceOriginale, aCodiceOriginale) = 0)
    then
    begin
      Result := FAgganci[i];
      Break
    end;

end;

procedure TVersione.OrinaxMateriale;
var
  i, j: Integer;
  tmp: Taggancio;
begin
  for i := 0 to ContaAgganci - 2 do
    for j := i + 1 to ContaAgganci - 1 do
      if CompareText(Agganci[i].Parte.Materiale, Agganci[j].Parte.Materiale) > 0
      then
      begin
        tmp := Agganci[i];
        Agganci[i] := Agganci[j];
        Agganci[j] := tmp;
      end;

end;

procedure TVersione.SetAggancio(index: Integer; aParte: Taggancio);
var
  k: Integer;
begin

  if index >= FContaAgganci then
  begin
    k := Length(FAgganci);
    SetLength(FAgganci, k + 10);
  end;

  FAgganci[index] := aParte;

end;

{ TModello }

procedure TModello.AddPart(aPart: TParte);
begin
  SetParte(FContaParti, aPart);
end;

constructor TModello.Create;
begin
  inherited;
  FContaParti := 0;
  FContaVersioni := 0;
  SetLength(FParti, 100);
  SetLength(FVersioni, 20);

end;

destructor TModello.Destroy;
var
  i: Integer;
begin

  for i := Low(FParti) to High(FParti) do
    if Assigned(FParti[i]) then
      FParti[i].Free;

  for i := Low(FVersioni) to High(FVersioni) do
    if Assigned(FVersioni[i]) then
      FVersioni[i].Free;

  inherited;
end;

procedure TModello.EliminaTutto;
var
  i: Integer;
begin
  for i := Low(FParti) to High(FParti) do
    if Assigned(FParti[i]) then
      FreeAndNil(FParti[i]);

  FContaParti := 0;

  for i := Low(FVersioni) to High(FVersioni) do
    if Assigned(FVersioni[i]) then
      FreeAndNil(FVersioni[i]);

  FContaVersioni := 0;

end;

function TModello.GetPartByCodiceOriginale(aOriginaCode: string): TParte;
var
  i: Integer;
begin
  Result := nil;
  i := Low(FParti);
  while (i <= High(FParti)) and (Result = nil) do
  begin

    if (Assigned(FParti[i])) and (FParti[i].CodiceOriginale = aOriginaCode) then
      Result := FParti[i];

    inc(i)
  end;

end;

function TModello.GetParte(index: Integer): TParte;
begin
  if (index >= 0) and (index < FContaParti) then
    Result := FParti[index];

end;

function TModello.GetVersione(index: Integer): TVersione;
begin
  if (index >= 0) and (index < FContaVersioni) then
    Result := FVersioni[index];
end;

function TModello.GetVersioniGemelle(aVersione: string): string;
var
  i: Integer;
begin
  Result := '';
  for i := 0 to ContaVersioni - 1 do
    if Versioni[i].GemmelloDi = aVersione then
      Result := Result + Versioni[i].CodiceVersione + ' ';

end;

function TModello.IsThereThisPart(aCodiceOriginale: string): Boolean;
var
  i: Integer;
begin
  Result := False;
  i := Low(FParti);
  while (i <= High(FParti)) and (not Result) do
  begin

    if (Assigned(FParti[i])) and (FParti[i].CodiceOriginale = aCodiceOriginale)
    then
      Result := True;

    inc(i)
  end;

end;

procedure TModello.OrdinaParti(c: TComparerFunction);
var
  i, j: Integer;
  tmp: TParte;
  R: Integer;
begin

  for i := 0 to FContaParti - 2 do
  begin
    for j := i + 1 to FContaParti - 1 do
    begin
      R := c(FParti[i], FParti[j]);
      if R > 0 then
      begin
        tmp := FParti[i];
        FParti[i] := FParti[j];
        FParti[j] := tmp;

      end;

    end;

  end;

end;

procedure TModello.OrdinaPartiXMateriale;

begin
  OrdinaParti(ConfronatMaterialeParti);

  RinumeraParti;

end;

procedure TModello.RinumeraParti;
var
  i: Integer;
  j, k: Integer;
begin

  j := 0;
  k := 499;
  for i := 0 to FContaParti - 1 do
  begin
    if FParti[i].FCodLavFase1 = '01' then
    begin
      inc(j);
      FParti[i].Tag := j;
      FParti[i].Codice := Self.FNome + '_' + j.ToString;
      FParti[i].AlphaFile := '\Nat' + FNome + '\' + FParti[i].Materiale + '\' +
        FParti[i].Codice + '.ard';
    end
    else
    begin
      inc(k);
      FParti[i].Tag := k;
      FParti[i].Codice := Self.FNome + '_' + k.ToString;

    end;

  end;
end;

procedure TModello.SetParte(index: Integer; aParte: TParte);
begin
  if index >= FContaParti then
    SetLength(FParti, Length(FParti) + 10);

  FParti[index] := aParte;
  inc(FContaParti);

end;

procedure TModello.SetVersione(index: Integer; aVersione: TVersione);
begin
  if index >= FContaVersioni then
    SetLength(FVersioni, Length(FVersioni) + 10);

  FVersioni[index] := aVersione;
  inc(FContaVersioni);
end;

{ Taggancio }

// destructor Taggancio.Destroy;
// begin
//
// if Assigned( Parte) then Parte.Free;
// inherited;
// end;

{ TParte }

function TParte.GetDescrizione: string;
var
  first: string;
begin

  Result := FDescrizione;

  first := UpperCase(Copy(FDescrizione, 1, 1));

  if first = 'B' then
    Result := 'BRACCIO';
  if first = 'C' then
    Result := 'CASSONE';

  if first = 'D' then
    Result := 'SPALLIERA RCL';
  if first = 'F' then
    Result := 'FONDO';

  if first = 'O' then
    Result := 'ORECCHIO';
  if first = 'S' then
    Result := 'SPALLIERA';
  if first = 'T' then
    Result := 'TELAIO RCL';

end;

initialization

Modello := TModello.Create;

finalization

Modello.Free;

end.
