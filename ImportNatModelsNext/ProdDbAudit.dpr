program ProdDbAudit;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  Data.DB,
  Uni,
  MySQLUniProvider,
  AppConfig,
  ModelRepository;

var
  Provider: TMySQLUniProvider;
  Connection: TUniConnection;
  Query: TUniQuery;
  Config: TDatabaseConfig;

procedure OpenQuery(const Sql: string);
begin
  Query.Close;
  Query.SQL.Text := Sql;
  Query.Open;
end;

procedure PrintCurrentQuery;
var
  I: Integer;
  Line: string;
begin
  while not Query.Eof do
  begin
    Line := '';
    for I := 0 to Query.FieldCount - 1 do
    begin
      if I > 0 then
        Line := Line + ' | ';
      Line := Line + Query.Fields[I].FieldName + '=' + Query.Fields[I].AsString;
    end;
    Writeln(Line);
    Query.Next;
  end;
end;

begin
  try
    Provider := TMySQLUniProvider.Create(nil);
    Connection := TUniConnection.Create(nil);
    Query := TUniQuery.Create(nil);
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

      Writeln('Connessione OK a ' + Config.Server);
      Writeln;

      Writeln('Distribuzione fase 1 per fascia tag:');
      OpenQuery(
        'SELECT CASE WHEN pf.Tag < 500 THEN ''001-499'' ELSE ''500+'' END AS fascia, ' +
        'fl.Codice_lavorazione, COUNT(*) AS righe ' +
        'FROM parti_fusto pf ' +
        'JOIN fasi_di_lavorazione fl ON fl.IdParte = pf.IdParte AND fl.numero_fase = 1 ' +
        'GROUP BY fascia, fl.Codice_lavorazione ' +
        'ORDER BY fascia, fl.Codice_lavorazione');
      PrintCurrentQuery;
      Writeln;

      Writeln('Incoerenze: tag 1-499 con lavorazione diversa da 01:');
      OpenQuery(
        'SELECT pf.Modello, pf.Codice, pf.Tag, pf.Materiale, pf.codice_parte_cliente, fl.Codice_lavorazione ' +
        'FROM parti_fusto pf ' +
        'JOIN fasi_di_lavorazione fl ON fl.IdParte = pf.IdParte AND fl.numero_fase = 1 ' +
        'WHERE pf.Tag < 500 AND fl.Codice_lavorazione <> ''01'' ' +
        'ORDER BY pf.Modello, pf.Tag LIMIT 50');
      PrintCurrentQuery;
      Writeln;

      Writeln('Incoerenze: tag 500+ con lavorazione non 02/03:');
      OpenQuery(
        'SELECT pf.Modello, pf.Codice, pf.Tag, pf.Materiale, pf.codice_parte_cliente, fl.Codice_lavorazione ' +
        'FROM parti_fusto pf ' +
        'JOIN fasi_di_lavorazione fl ON fl.IdParte = pf.IdParte AND fl.numero_fase = 1 ' +
        'WHERE pf.Tag >= 500 AND fl.Codice_lavorazione NOT IN (''02'', ''03'') ' +
        'ORDER BY pf.Modello, pf.Tag LIMIT 50');
      PrintCurrentQuery;
      Writeln;

      Writeln('Riepilogo incoerenze per modello:');
      OpenQuery(
        'SELECT pf.Modello, ' +
        'SUM(CASE WHEN pf.Tag < 500 AND fl.Codice_lavorazione <> ''01'' THEN 1 ELSE 0 END) AS err_sotto_500, ' +
        'SUM(CASE WHEN pf.Tag >= 500 AND fl.Codice_lavorazione NOT IN (''02'', ''03'') THEN 1 ELSE 0 END) AS err_da_500, ' +
        'COUNT(*) AS parti_con_fase1 ' +
        'FROM parti_fusto pf ' +
        'JOIN fasi_di_lavorazione fl ON fl.IdParte = pf.IdParte AND fl.numero_fase = 1 ' +
        'GROUP BY pf.Modello ' +
        'HAVING err_sotto_500 > 0 OR err_da_500 > 0 ' +
        'ORDER BY pf.Modello LIMIT 100');
      PrintCurrentQuery;
      Writeln;

      Writeln('Controllo modelli campione C260/C320/C349:');
      OpenQuery(
        'SELECT pf.Modello, ' +
        'SUM(CASE WHEN pf.Tag < 500 THEN 1 ELSE 0 END) AS parti_001_499, ' +
        'SUM(CASE WHEN pf.Tag < 500 AND fl.Codice_lavorazione = ''01'' THEN 1 ELSE 0 END) AS ok_001_499, ' +
        'SUM(CASE WHEN pf.Tag >= 500 THEN 1 ELSE 0 END) AS parti_500, ' +
        'SUM(CASE WHEN pf.Tag >= 500 AND fl.Codice_lavorazione IN (''02'', ''03'') THEN 1 ELSE 0 END) AS ok_500, ' +
        'SUM(CASE WHEN pf.Tag < 500 AND fl.Codice_lavorazione <> ''01'' THEN 1 ELSE 0 END) AS err_001_499, ' +
        'SUM(CASE WHEN pf.Tag >= 500 AND fl.Codice_lavorazione NOT IN (''02'', ''03'') THEN 1 ELSE 0 END) AS err_500 ' +
        'FROM parti_fusto pf ' +
        'LEFT JOIN fasi_di_lavorazione fl ON fl.IdParte = pf.IdParte AND fl.numero_fase = 1 ' +
        'WHERE pf.Modello IN (''C260'', ''C320'', ''C349'') ' +
        'GROUP BY pf.Modello ORDER BY pf.Modello');
      PrintCurrentQuery;
      Writeln;

      Writeln('Parti campione senza fase 1:');
      OpenQuery(
        'SELECT pf.Modello, pf.IdParte, pf.Codice, pf.Tag, pf.Materiale, pf.codice_parte_cliente ' +
        'FROM parti_fusto pf ' +
        'LEFT JOIN fasi_di_lavorazione fl ON fl.IdParte = pf.IdParte AND fl.numero_fase = 1 ' +
        'WHERE pf.Modello IN (''C260'', ''C320'', ''C349'') AND fl.IdParte IS NULL ' +
        'ORDER BY pf.Modello, pf.Tag');
      PrintCurrentQuery;
    finally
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
