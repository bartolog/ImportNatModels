unit ModelRepository;

interface

uses
  System.Classes,
  System.SysUtils,
  System.Generics.Collections,
  Data.DB,
  ModelTypes,
  Uni,
  MySQLUniProvider;

type
  TDatabaseConfig = record
    Server: string;
    Database: string;
    Username: string;
    Password: string;
    Port: Integer;
  end;

  ERegistrationQuantityMismatch = class(Exception);

  TModelRepository = class
  private
    FProvider: TMySQLUniProvider;
    FConnection: TUniConnection;
    procedure ConfigureConnection(const Config: TDatabaseConfig);
    function CreateQuery: TUniQuery;
    function IsMaterialSelected(const Material: string; Materials: TStrings): Boolean;
    function ShouldProcessPart(Part: TPart; ReplaceSelectedMaterials: Boolean;
      Materials: TStrings): Boolean;
    procedure DeleteExistingModel(const AModel: TModel);
    function VersionExists(Version: TVersion): Boolean;
    function FindExistingPartByOriginalCode(Part: TPart): Boolean;
    function MaxPartTag(AModel: TModel; Shaped: Boolean): Integer;
    procedure PrepareAppendPartCodes(AModel: TModel);
    procedure PrepareReplaceMaterialPartCodes(AModel: TModel; Materials: TStrings);
    procedure DeleteExistingMaterials(AModel: TModel; Materials: TStrings; Log: TStrings);
    function CompositionExists(Version: TVersion; Item: TAssemblyItem): Boolean;
    function WorkPhaseExists(Part: TPart; PhaseNumber: Integer): Boolean;
    procedure UpdateWorkPhaseQuoteIfEmpty(Part: TPart; PhaseNumber: Integer;
      const ANote, AQuote: string);
    procedure InsertVersions(AModel: TModel; AppendToExistingModel: Boolean);
    procedure InsertParts(AModel: TModel; AppendToExistingModel: Boolean;
      ReplaceSelectedMaterials: Boolean; Materials: TStrings);
    procedure LoadVersionIds(AModel: TModel);
    procedure LoadPartIds(AModel: TModel; ReplaceSelectedMaterials: Boolean; Materials: TStrings);
    procedure InsertWorkPhases(AModel: TModel; AppendToExistingModel: Boolean;
      ReplaceSelectedMaterials: Boolean; Materials: TStrings);
    procedure InsertComposition(AModel: TModel; AppendToExistingModel: Boolean;
      ReplaceSelectedMaterials: Boolean; Materials: TStrings);
    procedure VerifyRegistration(AModel: TModel; ReplaceSelectedMaterials: Boolean;
      Materials: TStrings; IgnoreQuantityMismatch: Boolean; Log: TStrings;
      out VerifiedParts, VerifiedItems: Integer);
  public
    constructor Create;
    destructor Destroy; override;

    procedure PrepareAppendModelPartCodes(AModel: TModel; const Config: TDatabaseConfig;
      Log: TStrings);
    procedure RegisterModel(AModel: TModel; const Config: TDatabaseConfig;
      AppendToExistingModel: Boolean; ReplaceSelectedMaterials: Boolean;
      Materials: TStrings; Log: TStrings; AppendCodesPrepared: Boolean = False;
      IgnoreQuantityMismatch: Boolean = False);
  end;

implementation

type
  TExistingPartInfo = record
    Code: string;
    Tag: Integer;
    AlphaCamFile: string;
  end;

constructor TModelRepository.Create;
begin
  inherited;
  FProvider := TMySQLUniProvider.Create(nil);
  FConnection := TUniConnection.Create(nil);
  FConnection.ProviderName := 'MySQL';
  FConnection.LoginPrompt := False;
end;

destructor TModelRepository.Destroy;
begin
  FConnection.Free;
  FProvider.Free;
  inherited;
end;

procedure TModelRepository.ConfigureConnection(const Config: TDatabaseConfig);
begin
  FConnection.Connected := False;
  FConnection.Server := Config.Server;
  FConnection.Database := Config.Database;
  FConnection.Username := Config.Username;
  FConnection.Password := Config.Password;
  FConnection.Port := Config.Port;
end;

function TModelRepository.CreateQuery: TUniQuery;
begin
  Result := TUniQuery.Create(nil);
  Result.Connection := FConnection;
end;

function TModelRepository.IsMaterialSelected(const Material: string; Materials: TStrings): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to Materials.Count - 1 do
    if SameText(Trim(Materials[I]), Trim(Material)) then
      Exit(True);
end;

function TModelRepository.ShouldProcessPart(Part: TPart;
  ReplaceSelectedMaterials: Boolean; Materials: TStrings): Boolean;
begin
  Result := (not ReplaceSelectedMaterials) or IsMaterialSelected(Part.Material, Materials);
end;

procedure TModelRepository.DeleteExistingModel(const AModel: TModel);
var
  Query: TUniQuery;
begin
  Query := CreateQuery;
  try
    Query.SQL.Text := 'CALL EliminaModello(:inModello, :inCodiceCliente)';
    Query.ParamByName('inModello').AsString := AModel.Name;
    Query.ParamByName('inCodiceCliente').AsString := AModel.CustomerCode;
    Query.ExecSQL;
  finally
    Query.Free;
  end;
end;

function TModelRepository.VersionExists(Version: TVersion): Boolean;
var
  Query: TUniQuery;
begin
  Query := CreateQuery;
  try
    Query.SQL.Text :=
      'SELECT COUNT(*) AS cnt FROM fusti ' +
      'WHERE CodiceCliente = :p_codicecliente ' +
      'AND Codice = :p_codice ' +
      'AND Modello = :p_modello';
    Query.ParamByName('p_codicecliente').AsString := Version.CustomerCode;
    Query.ParamByName('p_codice').AsString := Version.Code;
    Query.ParamByName('p_modello').AsString := Version.ModelCode;
    Query.Open;
    Result := Query.FieldByName('cnt').AsInteger > 0;
  finally
    Query.Free;
  end;
end;

function TModelRepository.FindExistingPartByOriginalCode(Part: TPart): Boolean;
var
  Query: TUniQuery;
begin
  Query := CreateQuery;
  try
    Query.SQL.Text :=
      'SELECT IdParte, Codice, Tag, AlphacamFile FROM parti_fusto ' +
      'WHERE CodiceCliente = :p_codicecliente ' +
      'AND Modello = :p_modello ' +
      'AND codice_parte_cliente = :p_codice_parte_cliente';
    Query.ParamByName('p_codicecliente').AsString := Part.CustomerCode;
    Query.ParamByName('p_modello').AsString := Part.ModelCode;
    Query.ParamByName('p_codice_parte_cliente').AsString := Part.OriginalCode;
    Query.Open;
    Result := not Query.IsEmpty;
    if Result then
    begin
      Part.IdParte := Query.FieldByName('IdParte').AsInteger;
      Part.Code := Query.FieldByName('Codice').AsString;
      Part.Tag := Query.FieldByName('Tag').AsInteger;
      Part.AlphaCamFile := Query.FieldByName('AlphacamFile').AsString;
      Part.Existing := True;
    end;
  finally
    Query.Free;
  end;
end;

function TModelRepository.MaxPartTag(AModel: TModel; Shaped: Boolean): Integer;
var
  Query: TUniQuery;
begin
  Query := CreateQuery;
  try
    if Shaped then
      Query.SQL.Text :=
        'SELECT COALESCE(MAX(Tag), 0) AS max_tag FROM parti_fusto ' +
        'WHERE CodiceCliente = :p_codicecliente AND Modello = :p_modello AND Tag < 500'
    else
      Query.SQL.Text :=
        'SELECT COALESCE(MAX(Tag), 499) AS max_tag FROM parti_fusto ' +
        'WHERE CodiceCliente = :p_codicecliente AND Modello = :p_modello AND Tag >= 500';

    Query.ParamByName('p_codicecliente').AsString := AModel.CustomerCode;
    Query.ParamByName('p_modello').AsString := AModel.Name;
    Query.Open;
    Result := Query.FieldByName('max_tag').AsInteger;
    if (not Shaped) and (Result < 499) then
      Result := 499;
  finally
    Query.Free;
  end;
end;

procedure TModelRepository.PrepareAppendPartCodes(AModel: TModel);
var
  I: Integer;
  ShapedTag: Integer;
  PanelTag: Integer;
  Part: TPart;
begin
  ShapedTag := MaxPartTag(AModel, True);
  PanelTag := MaxPartTag(AModel, False);

  for I := 0 to AModel.PartCount - 1 do
  begin
    Part := AModel.Parts[I];
    Part.Existing := False;
    if FindExistingPartByOriginalCode(Part) then
      Continue;

    if Part.Kind = pkShaped then
    begin
      Inc(ShapedTag);
      Part.Tag := ShapedTag;
      Part.Code := AModel.Name + '_' + ShapedTag.ToString;
      Part.AlphaCamFile := '\Nat' + AModel.Name + '\' + Part.Material + '\' + Part.Code + '.ard';
    end
    else
    begin
      Inc(PanelTag);
      Part.Tag := PanelTag;
      Part.Code := AModel.Name + '_' + PanelTag.ToString;
      Part.AlphaCamFile := '';
    end;
  end;
end;

procedure TModelRepository.PrepareAppendModelPartCodes(AModel: TModel;
  const Config: TDatabaseConfig; Log: TStrings);
begin
  if AModel.PartCount = 0 then
    raise Exception.Create('Il modello non e stato caricato.');

  ConfigureConnection(Config);
  Log.Add('Connessione al database per progressivi modello esistente...');
  FConnection.Connect;
  try
    Log.Add('Preparazione codici parti per aggiornamento modello esistente...');
    PrepareAppendPartCodes(AModel);
  finally
    FConnection.Connected := False;
  end;
end;

procedure TModelRepository.PrepareReplaceMaterialPartCodes(AModel: TModel; Materials: TStrings);
var
  Query: TUniQuery;
  Existing: TDictionary<string, TExistingPartInfo>;
  Info: TExistingPartInfo;
  I: Integer;
  ShapedTag: Integer;
  PanelTag: Integer;
  Part: TPart;
begin
  Existing := TDictionary<string, TExistingPartInfo>.Create;
  Query := CreateQuery;
  try
    Query.SQL.Text :=
      'SELECT codice_parte_cliente, Codice, Tag, AlphacamFile FROM parti_fusto ' +
      'WHERE CodiceCliente = :p_codicecliente AND Modello = :p_modello ' +
      'AND LOWER(Materiale) = LOWER(:p_materiale)';

    for I := 0 to Materials.Count - 1 do
    begin
      Query.Close;
      Query.ParamByName('p_codicecliente').AsString := AModel.CustomerCode;
      Query.ParamByName('p_modello').AsString := AModel.Name;
      Query.ParamByName('p_materiale').AsString := Trim(Materials[I]);
      Query.Open;
      while not Query.Eof do
      begin
        Info.Code := Query.FieldByName('Codice').AsString;
        Info.Tag := Query.FieldByName('Tag').AsInteger;
        Info.AlphaCamFile := Query.FieldByName('AlphacamFile').AsString;
        Existing.AddOrSetValue(Query.FieldByName('codice_parte_cliente').AsString, Info);
        Query.Next;
      end;
    end;

    ShapedTag := MaxPartTag(AModel, True);
    PanelTag := MaxPartTag(AModel, False);

    for I := 0 to AModel.PartCount - 1 do
    begin
      Part := AModel.Parts[I];
      Part.Existing := not IsMaterialSelected(Part.Material, Materials);
      if Part.Existing then
        Continue;

      if Existing.TryGetValue(Part.OriginalCode, Info) then
      begin
        Part.Code := Info.Code;
        Part.Tag := Info.Tag;
        Part.AlphaCamFile := Info.AlphaCamFile;
        Continue;
      end;

      if Part.Kind = pkShaped then
      begin
        Inc(ShapedTag);
        Part.Tag := ShapedTag;
        Part.Code := AModel.Name + '_' + ShapedTag.ToString;
        Part.AlphaCamFile := '\Nat' + AModel.Name + '\' + Part.Material + '\' + Part.Code + '.ard';
      end
      else
      begin
        Inc(PanelTag);
        Part.Tag := PanelTag;
        Part.Code := AModel.Name + '_' + PanelTag.ToString;
        Part.AlphaCamFile := '';
      end;
    end;
  finally
    Query.Free;
    Existing.Free;
  end;
end;

procedure TModelRepository.DeleteExistingMaterials(AModel: TModel; Materials: TStrings; Log: TStrings);
var
  Query: TUniQuery;
  I: Integer;
  Material: string;
begin
  Query := CreateQuery;
  try
    for I := 0 to Materials.Count - 1 do
    begin
      Material := Trim(Materials[I]);
      if Material = '' then
        Continue;

      Query.SQL.Text :=
        'DELETE cf FROM composizione_fusto cf ' +
        'JOIN parti_fusto pf ON pf.IdParte = cf.IdParte ' +
        'WHERE pf.CodiceCliente = :p_codicecliente AND pf.Modello = :p_modello ' +
        'AND LOWER(pf.Materiale) = LOWER(:p_materiale)';
      Query.ParamByName('p_codicecliente').AsString := AModel.CustomerCode;
      Query.ParamByName('p_modello').AsString := AModel.Name;
      Query.ParamByName('p_materiale').AsString := Material;
      Query.ExecSQL;

      Query.SQL.Text :=
        'DELETE fl FROM fasi_di_lavorazione fl ' +
        'JOIN parti_fusto pf ON pf.IdParte = fl.IdParte ' +
        'WHERE pf.CodiceCliente = :p_codicecliente AND pf.Modello = :p_modello ' +
        'AND LOWER(pf.Materiale) = LOWER(:p_materiale)';
      Query.ParamByName('p_codicecliente').AsString := AModel.CustomerCode;
      Query.ParamByName('p_modello').AsString := AModel.Name;
      Query.ParamByName('p_materiale').AsString := Material;
      Query.ExecSQL;

      Query.SQL.Text :=
        'DELETE FROM parti_fusto ' +
        'WHERE CodiceCliente = :p_codicecliente AND Modello = :p_modello ' +
        'AND LOWER(Materiale) = LOWER(:p_materiale)';
      Query.ParamByName('p_codicecliente').AsString := AModel.CustomerCode;
      Query.ParamByName('p_modello').AsString := AModel.Name;
      Query.ParamByName('p_materiale').AsString := Material;
      Query.ExecSQL;
      Log.Add('Materiale sostituito: ' + Material);
    end;
  finally
    Query.Free;
  end;
end;

function TModelRepository.CompositionExists(Version: TVersion; Item: TAssemblyItem): Boolean;
var
  Query: TUniQuery;
begin
  Query := CreateQuery;
  try
    Query.SQL.Text :=
      'SELECT COUNT(*) AS cnt FROM composizione_fusto ' +
      'WHERE idFusto = :p_idfusto AND IdParte = :p_idparte';
    Query.ParamByName('p_idfusto').AsInteger := Version.FustoId;
    Query.ParamByName('p_idparte').AsInteger := Item.Part.IdParte;
    Query.Open;
    Result := Query.FieldByName('cnt').AsInteger > 0;
  finally
    Query.Free;
  end;
end;

function TModelRepository.WorkPhaseExists(Part: TPart; PhaseNumber: Integer): Boolean;
var
  Query: TUniQuery;
begin
  Query := CreateQuery;
  try
    Query.SQL.Text :=
      'SELECT COUNT(*) AS cnt FROM fasi_di_lavorazione ' +
      'WHERE IdParte = :p_idparte AND numero_fase = :p_numero_fase';
    Query.ParamByName('p_idparte').AsInteger := Part.IdParte;
    Query.ParamByName('p_numero_fase').AsInteger := PhaseNumber;
    Query.Open;
    Result := Query.FieldByName('cnt').AsInteger > 0;
  finally
    Query.Free;
  end;
end;

procedure TModelRepository.UpdateWorkPhaseQuoteIfEmpty(Part: TPart; PhaseNumber: Integer;
  const ANote, AQuote: string);
var
  Query: TUniQuery;
begin
  if AQuote = '' then
    Exit;

  Query := CreateQuery;
  try
    Query.SQL.Text :=
      'UPDATE fasi_di_lavorazione ' +
      'SET Quote = :p_quote, Nota = COALESCE(NULLIF(Nota, ''''), :p_nota) ' +
      'WHERE IdParte = :p_idparte AND numero_fase = :p_numero_fase ' +
      'AND (Quote IS NULL OR TRIM(Quote) = '''')';
    Query.ParamByName('p_quote').AsString := AQuote;
    Query.ParamByName('p_nota').AsString := ANote;
    Query.ParamByName('p_idparte').AsInteger := Part.IdParte;
    Query.ParamByName('p_numero_fase').AsInteger := PhaseNumber;
    Query.ExecSQL;
  finally
    Query.Free;
  end;
end;

procedure TModelRepository.InsertVersions(AModel: TModel; AppendToExistingModel: Boolean);
var
  Query: TUniQuery;
  I: Integer;
  Version: TVersion;
begin
  Query := CreateQuery;
  try
    Query.SQL.Text :=
      'INSERT INTO fusti ' +
      '(CodiceCliente, Codice, Modello, Codice_originale, Descrizione) ' +
      'VALUES (:P_CodiceCliente, :P_Codice, :P_Modello, :P_Codice_originale, :P_Descrizione)';

    for I := 0 to AModel.VersionCount - 1 do
    begin
      Version := AModel.Versions[I];
      Version.Existing := AppendToExistingModel and VersionExists(Version);
      if Version.Existing then
        Continue;

      Query.ParamByName('P_CodiceCliente').AsString := Version.CustomerCode;
      Query.ParamByName('P_Codice').AsString := Version.Code;
      Query.ParamByName('P_Modello').AsString := Version.ModelCode;
      Query.ParamByName('P_Codice_originale').AsString := Version.OriginalCode;
      Query.ParamByName('P_Descrizione').AsString := Version.Description;
      Query.ExecSQL;
    end;
  finally
    Query.Free;
  end;
end;

procedure TModelRepository.InsertParts(AModel: TModel; AppendToExistingModel: Boolean;
  ReplaceSelectedMaterials: Boolean; Materials: TStrings);
var
  Query: TUniQuery;
  I: Integer;
  Part: TPart;
begin
  Query := CreateQuery;
  try
    Query.SQL.Text :=
      'INSERT INTO parti_fusto ' +
      '(Codice, CodiceCliente, Modello, Descrizione, Materiale, Spessore, AlphacamFile, ' +
      'Lunghezza, Larghezza, Area, Perimetro, Tag, codice_parte_cliente) ' +
      'VALUES (:P_Codice, :P_CodiceCliente, :P_Modello, :P_Descrizione, :P_Materiale, ' +
      ':P_Spessore, :P_AlphacamFile, :P_Lunghezza, :P_Larghezza, :P_Area, :P_Perimetro, ' +
      ':P_Tag, :P_codice_parte_cliente)';

    for I := 0 to AModel.PartCount - 1 do
    begin
      Part := AModel.Parts[I];
      if not ShouldProcessPart(Part, ReplaceSelectedMaterials, Materials) then
        Continue;
      if Part.Existing then
        Continue;

      Query.ParamByName('P_Codice').AsString := Part.Code;
      Query.ParamByName('P_CodiceCliente').AsString := Part.CustomerCode;
      Query.ParamByName('P_Modello').AsString := Part.ModelCode;
      Query.ParamByName('P_Descrizione').AsString := Part.Description;
      Query.ParamByName('P_Materiale').AsString := Part.Material;
      Query.ParamByName('P_Spessore').AsFloat := Part.Thickness;
      Query.ParamByName('P_AlphacamFile').AsString := Part.AlphaCamFile;
      Query.ParamByName('P_Lunghezza').AsFloat := Part.Length;
      Query.ParamByName('P_Larghezza').AsFloat := Part.Width;
      Query.ParamByName('P_Area').AsFloat := Part.Area;
      Query.ParamByName('P_Perimetro').AsFloat := Part.Perimeter;
      Query.ParamByName('P_Tag').AsInteger := Part.Tag;
      Query.ParamByName('P_codice_parte_cliente').AsString := Part.OriginalCode;
      Query.ExecSQL;
    end;
  finally
    Query.Free;
  end;
end;

procedure TModelRepository.LoadVersionIds(AModel: TModel);
var
  Query: TUniQuery;
  I: Integer;
  Version: TVersion;
begin
  Query := CreateQuery;
  try
    Query.SQL.Text :=
      'SELECT f.idFusto FROM fusti f ' +
      'WHERE f.CodiceCliente = :p_codicecliente ' +
      'AND f.Codice = :p_codice ' +
      'AND f.Modello = :p_modello';

    for I := 0 to AModel.VersionCount - 1 do
    begin
      Version := AModel.Versions[I];
      Query.Close;
      Query.ParamByName('p_codicecliente').AsString := Version.CustomerCode;
      Query.ParamByName('p_codice').AsString := Version.Code;
      Query.ParamByName('p_modello').AsString := Version.ModelCode;
      Query.Open;
      if Query.IsEmpty then
        raise Exception.CreateFmt('IdFusto non trovato per %s', [Version.Code]);
      Version.FustoId := Query.Fields[0].AsInteger;
    end;
  finally
    Query.Free;
  end;
end;

procedure TModelRepository.LoadPartIds(AModel: TModel; ReplaceSelectedMaterials: Boolean; Materials: TStrings);
var
  Query: TUniQuery;
  I: Integer;
  Part: TPart;
begin
  Query := CreateQuery;
  try
    Query.SQL.Text :=
      'SELECT pf.IdParte FROM parti_fusto pf ' +
      'WHERE pf.CodiceCliente = :p_codicecliente ' +
      'AND pf.Codice = :p_codice ' +
      'AND pf.Modello = :p_modello';

    for I := 0 to AModel.PartCount - 1 do
    begin
      Part := AModel.Parts[I];
      if not ShouldProcessPart(Part, ReplaceSelectedMaterials, Materials) then
        Continue;
      Query.Close;
      Query.ParamByName('p_codicecliente').AsString := Part.CustomerCode;
      Query.ParamByName('p_codice').AsString := Part.Code;
      Query.ParamByName('p_modello').AsString := Part.ModelCode;
      Query.Open;
      if Query.IsEmpty then
        raise Exception.CreateFmt('IdParte non trovato per %s', [Part.Code]);
      Part.IdParte := Query.Fields[0].AsInteger;
    end;
  finally
    Query.Free;
  end;
end;

procedure TModelRepository.InsertWorkPhases(AModel: TModel; AppendToExistingModel: Boolean;
  ReplaceSelectedMaterials: Boolean; Materials: TStrings);
var
  Query: TUniQuery;
  I: Integer;
  PhaseNumber: Integer;
  Part: TPart;
  WorkPhase: TWorkPhase;

  procedure InsertPhase(APart: TPart; APhaseNumber: Integer;
    const ACode, ANote, AQuote: string);
  begin
    if Trim(ACode) = '' then
      Exit;

    if AppendToExistingModel and WorkPhaseExists(APart, APhaseNumber) then
      Exit;

    Query.ParamByName('P_IdParte').AsInteger := APart.IdParte;
    Query.ParamByName('p_numero_fase').AsInteger := APhaseNumber;
    Query.ParamByName('p_Codice_lavorazione').AsString := ACode;
    Query.ParamByName('p_Nota').AsString := ANote;
    Query.ParamByName('p_Quote').AsString := AQuote;
    Query.ExecSQL;
  end;
begin
  Query := CreateQuery;
  try
    Query.SQL.Text :=
      'INSERT INTO fasi_di_lavorazione ' +
      '(IdParte, numero_fase, Codice_lavorazione, Nota, Quote) ' +
      'VALUES (:P_IdParte, :p_numero_fase, :p_Codice_lavorazione, :p_Nota, :p_Quote)';

    for I := 0 to AModel.PartCount - 1 do
    begin
      Part := AModel.Parts[I];
      if not ShouldProcessPart(Part, ReplaceSelectedMaterials, Materials) then
        Continue;
      PhaseNumber := 1;

      InsertPhase(Part, PhaseNumber, Part.WorkPhase1Code, Part.WorkNotes, '');
      Inc(PhaseNumber);

      InsertPhase(Part, PhaseNumber, Part.WorkPhase2Code, Part.WorkNotes2, '');
      if Part.WorkPhase2Code <> '' then
        Inc(PhaseNumber);

      if Part.WorkPhases.Count > 0 then
      begin
        for WorkPhase in Part.WorkPhases do
        begin
          InsertPhase(Part, PhaseNumber, WorkPhase.Code, WorkPhase.Note, WorkPhase.Quote);
          if AppendToExistingModel then
            UpdateWorkPhaseQuoteIfEmpty(Part, PhaseNumber, WorkPhase.Note, WorkPhase.Quote);
          Inc(PhaseNumber);
        end;
      end
      else if Part.ExtraMachining <> '' then
      begin
        if Part.ExtraMachiningCode = '' then
          Part.ExtraMachiningCode := '09';
        InsertPhase(Part, PhaseNumber, Part.ExtraMachiningCode,
          Part.ExtraMachining, Part.ExtraMachiningQuote);
        if AppendToExistingModel then
          UpdateWorkPhaseQuoteIfEmpty(Part, PhaseNumber, Part.ExtraMachining,
            Part.ExtraMachiningQuote);
      end;
    end;
  finally
    Query.Free;
  end;
end;

procedure TModelRepository.InsertComposition(AModel: TModel; AppendToExistingModel: Boolean;
  ReplaceSelectedMaterials: Boolean; Materials: TStrings);
var
  Query: TUniQuery;
  I: Integer;
  J: Integer;
  Version: TVersion;
  Item: TAssemblyItem;
begin
  Query := CreateQuery;
  try
    Query.SQL.Text :=
      'INSERT INTO composizione_fusto (idFusto, IdParte, Qta) ' +
      'VALUES (:P_idFusto, :P_IdParte, :P_Qta)';

    for I := 0 to AModel.VersionCount - 1 do
    begin
      Version := AModel.Versions[I];
      for J := 0 to Version.ItemCount - 1 do
      begin
        Item := Version.Items[J];
        if not ShouldProcessPart(Item.Part, ReplaceSelectedMaterials, Materials) then
          Continue;
        if AppendToExistingModel and CompositionExists(Version, Item) then
          Continue;

        Query.ParamByName('P_idFusto').AsInteger := Version.FustoId;
        Query.ParamByName('P_IdParte').AsInteger := Item.Part.IdParte;
        Query.ParamByName('P_Qta').AsFloat := Item.Quantity;
        Query.ExecSQL;
      end;
    end;
  finally
    Query.Free;
  end;
end;

procedure TModelRepository.VerifyRegistration(AModel: TModel;
  ReplaceSelectedMaterials: Boolean; Materials: TStrings;
  IgnoreQuantityMismatch: Boolean; Log: TStrings;
  out VerifiedParts, VerifiedItems: Integer);
var
  Query: TUniQuery;
  I: Integer;
  J: Integer;
  Part: TPart;
  Version: TVersion;
  Item: TAssemblyItem;
  StoredQuantity: Double;
  ItemKey: string;
  RegisteredItems: TDictionary<string, Double>;
begin
  VerifiedParts := 0;
  VerifiedItems := 0;

  for I := 0 to AModel.PartCount - 1 do
  begin
    Part := AModel.Parts[I];
    if not ShouldProcessPart(Part, ReplaceSelectedMaterials, Materials) then
      Continue;
    if Part.IdParte <= 0 then
      raise Exception.CreateFmt(
        'Verifica registrazione fallita: parte %s senza IdParte.', [Part.OriginalCode]);
    Inc(VerifiedParts);
  end;

  RegisteredItems := TDictionary<string, Double>.Create;
  Query := CreateQuery;
  try
    Query.SQL.Text :=
      'SELECT cf.idFusto, cf.IdParte, cf.Qta, pf.Materiale ' +
      'FROM composizione_fusto cf ' +
      'JOIN fusti f ON f.idFusto = cf.idFusto ' +
      'JOIN parti_fusto pf ON pf.IdParte = cf.IdParte ' +
      'WHERE f.CodiceCliente = :p_codicecliente AND f.Modello = :p_modello';
    Query.ParamByName('p_codicecliente').AsString := AModel.CustomerCode;
    Query.ParamByName('p_modello').AsString := AModel.Name;
    Query.Open;
    while not Query.Eof do
    begin
      if ReplaceSelectedMaterials and
        (not IsMaterialSelected(Query.FieldByName('Materiale').AsString, Materials)) then
      begin
        Query.Next;
        Continue;
      end;
      ItemKey := Query.FieldByName('idFusto').AsString + ':' +
        Query.FieldByName('IdParte').AsString;
      if RegisteredItems.ContainsKey(ItemKey) then
        raise Exception.CreateFmt(
          'Verifica registrazione fallita: composizione duplicata %s.', [ItemKey]);
      RegisteredItems.Add(ItemKey, Query.FieldByName('Qta').AsFloat);
      Query.Next;
    end;

    for I := 0 to AModel.VersionCount - 1 do
    begin
      Version := AModel.Versions[I];
      for J := 0 to Version.ItemCount - 1 do
      begin
        Item := Version.Items[J];
        if not ShouldProcessPart(Item.Part, ReplaceSelectedMaterials, Materials) then
          Continue;

        ItemKey := Version.FustoId.ToString + ':' + Item.Part.IdParte.ToString;
        if not RegisteredItems.TryGetValue(ItemKey, StoredQuantity) then
          raise Exception.CreateFmt(
            'Verifica registrazione fallita: item %s assente dalla versione %s.',
            [Item.Part.OriginalCode, Version.Code]);

        if Abs(StoredQuantity - Item.Quantity) > 0.0001 then
        begin
          if not IgnoreQuantityMismatch then
            raise ERegistrationQuantityMismatch.CreateFmt(
              'Quantita discordante per la geometria %s nella versione %s: ' +
              'attesa %.4f, trovata %.4f.',
              [Item.Part.OriginalCode, Version.Code, Item.Quantity, StoredQuantity]);
          Log.Add(Format(
            'ATTENZIONE: ignorata quantita discordante per la geometria %s ' +
            'nella versione %s (attesa %.4f, registrata %.4f).',
            [Item.Part.OriginalCode, Version.Code, Item.Quantity, StoredQuantity]));
        end;
        Inc(VerifiedItems);
      end;
    end;
  finally
    Query.Free;
    RegisteredItems.Free;
  end;
end;

procedure TModelRepository.RegisterModel(AModel: TModel; const Config: TDatabaseConfig;
  AppendToExistingModel: Boolean; ReplaceSelectedMaterials: Boolean;
  Materials: TStrings; Log: TStrings; AppendCodesPrepared: Boolean;
  IgnoreQuantityMismatch: Boolean);
var
  VerifiedParts: Integer;
  VerifiedItems: Integer;
begin
  if AModel.PartCount = 0 then
    raise Exception.Create('Il modello non e stato caricato.');

  ConfigureConnection(Config);
  Log.Add('Connessione al database...');
  FConnection.Connect;
  FConnection.StartTransaction;
  try
    if AppendToExistingModel then
      Log.Add('Modalita aggiornamento: il modello esistente non verra eliminato.')
    else if ReplaceSelectedMaterials then
      Log.Add('Modalita sostituzione materiali: il modello esistente resta invariato.')
    else
    begin
      Log.Add('Eliminazione modello precedente...');
      DeleteExistingModel(AModel);
    end;

    if ReplaceSelectedMaterials then
    begin
      if Materials.Count = 0 then
        raise Exception.Create('Nessun materiale selezionato per la sostituzione.');
      Log.Add('Materiali da sostituire: ' + Materials.CommaText);
      Log.Add('Preparazione codici parti materiali selezionati...');
      PrepareReplaceMaterialPartCodes(AModel, Materials);
      Log.Add('Eliminazione parti esistenti dei materiali selezionati...');
      DeleteExistingMaterials(AModel, Materials, Log);
    end
    else
    begin
      Log.Add('Inserimento versioni...');
      InsertVersions(AModel, AppendToExistingModel);
    end;

    if AppendToExistingModel and (not ReplaceSelectedMaterials) and (not AppendCodesPrepared) then
    begin
      Log.Add('Preparazione codici parti nuove...');
      PrepareAppendPartCodes(AModel);
    end;

    Log.Add('Inserimento parti...');
    InsertParts(AModel, AppendToExistingModel, ReplaceSelectedMaterials, Materials);

    Log.Add('Lettura ID generati...');
    LoadVersionIds(AModel);
    LoadPartIds(AModel, ReplaceSelectedMaterials, Materials);

    Log.Add('Inserimento fasi di lavorazione...');
    InsertWorkPhases(AModel, AppendToExistingModel and (not ReplaceSelectedMaterials),
      ReplaceSelectedMaterials, Materials);

    Log.Add('Inserimento composizione fusti...');
    InsertComposition(AModel, AppendToExistingModel and (not ReplaceSelectedMaterials),
      ReplaceSelectedMaterials, Materials);

    Log.Add('Verifica finale registrazione...');
    VerifyRegistration(AModel, ReplaceSelectedMaterials, Materials,
      IgnoreQuantityMismatch, Log,
      VerifiedParts, VerifiedItems);
    Log.Add(Format('Verifica OK: %d parti e %d item registrati correttamente.',
      [VerifiedParts, VerifiedItems]));

    FConnection.Commit;
    Log.Add('Registrazione database completata.');
  except
    FConnection.Rollback;
    raise;
  end;
end;

end.
