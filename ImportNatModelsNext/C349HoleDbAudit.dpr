program C349HoleDbAudit;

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
  I: Integer;
  Line: string;
  Config: TDatabaseConfig;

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

      Query.SQL.Text :=
        'SELECT pf.IdParte, pf.Codice, pf.Tag, pf.Materiale, pf.Spessore, ' +
        'pf.Lunghezza, pf.Larghezza, pf.codice_parte_cliente, ' +
        'fl1.Codice_lavorazione AS fase1, fl1.Nota AS nota1, ' +
        'fl2.Codice_lavorazione AS fase2, fl2.Nota AS nota2, ' +
        'GROUP_CONCAT(DISTINCT f.Codice ORDER BY f.Codice SEPARATOR '','') AS versioni ' +
        'FROM parti_fusto pf ' +
        'LEFT JOIN fasi_di_lavorazione fl1 ON fl1.IdParte = pf.IdParte AND fl1.numero_fase = 1 ' +
        'LEFT JOIN fasi_di_lavorazione fl2 ON fl2.IdParte = pf.IdParte AND fl2.numero_fase = 2 ' +
        'LEFT JOIN composizione_fusto cf ON cf.IdParte = pf.IdParte ' +
        'LEFT JOIN fusti f ON f.idFusto = cf.idFusto ' +
        'WHERE pf.Modello = ''C349'' ' +
        'AND pf.codice_parte_cliente IN (''1034319'', ''1033102'', ''1033106'', ''1033107'', ''1033108'') ' +
        'GROUP BY pf.IdParte, pf.Codice, pf.Tag, pf.Materiale, pf.Spessore, pf.Lunghezza, pf.Larghezza, ' +
        'pf.codice_parte_cliente, fl1.Codice_lavorazione, fl1.Nota, fl2.Codice_lavorazione, fl2.Nota ' +
        'ORDER BY pf.Tag';
      Query.Open;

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
