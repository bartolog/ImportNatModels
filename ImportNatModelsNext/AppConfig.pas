unit AppConfig;

interface

uses
  ModelRepository;

function DefaultDatabaseConfig: TDatabaseConfig;
function LoadDatabaseConfig: TDatabaseConfig;
function DatabaseConfigFileName: string;
function MaterialMappingFileName: string;

implementation

uses
  System.SysUtils,
  System.IOUtils,
  System.IniFiles;

function DefaultDatabaseConfig: TDatabaseConfig;
begin
  Result.Server := 'localhost';
  Result.Port := 3306;
  Result.Database := 'falegnameria_fusti';
  Result.Username := '';
  Result.Password := '';
end;

function DatabaseConfigFileName: string;
begin
  Result := ExtractFilePath(ParamStr(0)) + 'Database.ini';
end;

function LoadDatabaseConfig: TDatabaseConfig;
var
  Ini: TIniFile;
  Defaults: TDatabaseConfig;
begin
  Defaults := DefaultDatabaseConfig;
  Result := Defaults;

  if not FileExists(DatabaseConfigFileName) then
    Exit;

  Ini := TIniFile.Create(DatabaseConfigFileName);
  try
    Result.Server := Ini.ReadString('Database', 'Server', Defaults.Server);
    Result.Port := Ini.ReadInteger('Database', 'Port', Defaults.Port);
    Result.Database := Ini.ReadString('Database', 'Name', Defaults.Database);
    Result.Username := Ini.ReadString('Database', 'Username', Defaults.Username);
    Result.Password := Ini.ReadString('Database', 'Password', Defaults.Password);
  finally
    Ini.Free;
  end;
end;

function MaterialMappingFileName: string;
var
  Folder: string;
  LegacyFile: string;
  Ini: TIniFile;
begin
  Folder := TPath.Combine(TPath.GetDocumentsPath, 'ImportNatModelsNext');
  Result := TPath.Combine(Folder, 'MaterialeMapping.ini');
  if FileExists(Result) then
    Exit;

  ForceDirectories(Folder);
  LegacyFile := ExtractFilePath(ParamStr(0)) + 'MaterialeMapping.ini';
  if FileExists(LegacyFile) then
    TFile.Copy(LegacyFile, Result, False);

  Ini := TIniFile.Create(Result);
  try
    if Ini.ReadString('Materiali', 'MULT.PI.FENOLICO', '') = '' then
      Ini.WriteString('Materiali', 'MULT.PI.FENOLICO', 'multistrato');
  finally
    Ini.Free;
  end;
end;

end.
