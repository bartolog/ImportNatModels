program QuoteDbAudit;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  System.Classes,
  Data.DB,
  Uni,
  MySQLUniProvider,
  AppConfig,
  ModelRepository;

var
  Provider: TMySQLUniProvider;
  Connection: TUniConnection;
  Query: TUniQuery;
  Columns: TStringList;
  Config: TDatabaseConfig;

procedure OpenQuery(const Sql: string);
begin
  Query.Close;
  Query.SQL.Text := Sql;
  Query.Open;
end;

procedure PrintCurrentQuery(const LimitRows: Integer = MaxInt);
var
  RowCount: Integer;
  I: Integer;
  Line: string;
begin
  RowCount := 0;
  while (not Query.Eof) and (RowCount < LimitRows) do
  begin
    Line := '';
    for I := 0 to Query.FieldCount - 1 do
    begin
      if I > 0 then
        Line := Line + ' | ';
      Line := Line + Query.Fields[I].FieldName + '=' + Query.Fields[I].AsString;
    end;
    Writeln(Line);
    Inc(RowCount);
    Query.Next;
  end;
end;

procedure PrintSamples(const ColumnName: string);
var
  Quoted: string;
begin
  Quoted := '`' + StringReplace(ColumnName, '`', '``', [rfReplaceAll]) + '`';
  Writeln;
  Writeln('=== Colonna ', ColumnName, ': esempi pannelli abete con valore ===');
  OpenQuery(
    'SELECT Modello, IdParte, Codice, Tag, Materiale, Spessore, Lunghezza, Larghezza, ' +
    'codice_parte_cliente, ' + Quoted + ' AS quote_value ' +
    'FROM parti_fusto ' +
    'WHERE Tag >= 500 AND LOWER(Materiale) LIKE ''%abete%'' ' +
    'AND ' + Quoted + ' IS NOT NULL AND TRIM(' + Quoted + ') <> '''' ' +
    'ORDER BY Modello, Tag LIMIT 80');
  PrintCurrentQuery;

  Writeln;
  Writeln('=== Colonna ', ColumnName, ': C349 codici fori 13,5 ===');
  OpenQuery(
    'SELECT Modello, IdParte, Codice, Tag, Materiale, Spessore, Lunghezza, Larghezza, ' +
    'codice_parte_cliente, ' + Quoted + ' AS quote_value ' +
    'FROM parti_fusto ' +
    'WHERE Modello = ''C349'' ' +
    'AND codice_parte_cliente IN (''1034319'', ''1033102'', ''1033106'', ''1033107'', ''1033108'') ' +
    'ORDER BY Tag');
  PrintCurrentQuery;
end;

procedure PrintWorkPhaseQuoteSamples;
begin
  Writeln;
  Writeln('=== fasi_di_lavorazione.Quote: esempi pannelli abete ===');
  OpenQuery(
    'SELECT pf.Modello, pf.IdParte, pf.Codice, pf.Tag, pf.Materiale, pf.Spessore, ' +
    'pf.Lunghezza, pf.Larghezza, pf.codice_parte_cliente, fl.numero_fase, ' +
    'fl.Codice_lavorazione, fl.Nota, fl.Quote ' +
    'FROM parti_fusto pf ' +
    'JOIN fasi_di_lavorazione fl ON fl.IdParte = pf.IdParte ' +
    'WHERE pf.Tag >= 500 AND LOWER(pf.Materiale) LIKE ''%abete%'' ' +
    'AND fl.Quote IS NOT NULL AND TRIM(fl.Quote) <> '''' ' +
    'ORDER BY pf.Modello, pf.Tag, fl.numero_fase LIMIT 120');
  PrintCurrentQuery;

  Writeln;
  Writeln('=== fasi_di_lavorazione.Quote: esempi con D13 o 13,5 ===');
  OpenQuery(
    'SELECT pf.Modello, pf.Codice, pf.Tag, pf.Materiale, pf.Lunghezza, pf.Larghezza, ' +
    'pf.codice_parte_cliente, fl.numero_fase, fl.Codice_lavorazione, fl.Nota, fl.Quote ' +
    'FROM parti_fusto pf ' +
    'JOIN fasi_di_lavorazione fl ON fl.IdParte = pf.IdParte ' +
    'WHERE fl.Quote LIKE ''%D13%'' OR fl.Quote LIKE ''%13,5%'' ' +
    'ORDER BY pf.Modello, pf.Tag LIMIT 80');
  PrintCurrentQuery;

  Writeln;
  Writeln('=== fasi_di_lavorazione.Quote: C349 codici fori 13,5 ===');
  OpenQuery(
    'SELECT pf.Modello, pf.IdParte, pf.Codice, pf.Tag, pf.Materiale, pf.Spessore, ' +
    'pf.Lunghezza, pf.Larghezza, pf.codice_parte_cliente, fl.numero_fase, ' +
    'fl.Codice_lavorazione, fl.Nota, fl.Quote ' +
    'FROM parti_fusto pf ' +
    'LEFT JOIN fasi_di_lavorazione fl ON fl.IdParte = pf.IdParte ' +
    'WHERE pf.Modello = ''C349'' ' +
    'AND pf.codice_parte_cliente IN (''1034319'', ''1033102'', ''1033106'', ''1033107'', ''1033108'') ' +
    'ORDER BY pf.Tag, fl.numero_fase');
  PrintCurrentQuery;
end;

begin
  try
    Provider := TMySQLUniProvider.Create(nil);
    Connection := TUniConnection.Create(nil);
    Query := TUniQuery.Create(nil);
    Columns := TStringList.Create;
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

      Writeln('Connessione OK');
      Writeln;
      Writeln('Colonne tipo quote nello schema:');
      OpenQuery(
        'SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE, CHARACTER_MAXIMUM_LENGTH ' +
        'FROM INFORMATION_SCHEMA.COLUMNS ' +
        'WHERE TABLE_SCHEMA = DATABASE() ' +
        'AND LOWER(COLUMN_NAME) LIKE ''%quot%'' ' +
        'ORDER BY TABLE_NAME, ORDINAL_POSITION');
      while not Query.Eof do
      begin
        Writeln(Query.FieldByName('TABLE_NAME').AsString, ' | ',
          Query.FieldByName('COLUMN_NAME').AsString, ' | ',
          Query.FieldByName('DATA_TYPE').AsString, ' | ',
          Query.FieldByName('CHARACTER_MAXIMUM_LENGTH').AsString);
        if SameText(Query.FieldByName('TABLE_NAME').AsString, 'parti_fusto') then
          Columns.Add(Query.FieldByName('COLUMN_NAME').AsString);
        Query.Next;
      end;

      if Columns.Count = 0 then
      begin
        Writeln;
        Writeln('Nessuna colonna quote trovata in parti_fusto.');
        PrintWorkPhaseQuoteSamples;
        Exit;
      end;

      PrintSamples(Columns[0]);
      PrintWorkPhaseQuoteSamples;
    finally
      Columns.Free;
      Query.Free;
      Connection.Free;
      Provider.Free;
    end;
  except
    on E: Exception do
    begin
      Writeln('ERRORE: ', E.ClassName, ': ', E.Message);
      Halt(1);
    end;
  end;
end.
