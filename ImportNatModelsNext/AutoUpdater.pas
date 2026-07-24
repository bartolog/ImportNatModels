unit AutoUpdater;

interface

uses
  System.Classes;

type
  TUpdateInfo = record
    Available: Boolean;
    CurrentVersion: string;
    LatestVersion: string;
    Url: string;
    Sha256: string;
    Notes: string;
  end;

  TAutoUpdater = class
  private
    class function CompareVersions(const Left, Right: string): Integer; static;
    class function GetApplicationVersion: string; static;
    class function GetManifestUrl: string; static;
    class function IsHttpUrl(const Value: string): Boolean; static;
    class function LocalPathFromUrl(const Value: string): string; static;
    class function ReadManifestText(const ManifestUrl: string): string; static;
    class function Sha256File(const FileName: string): string; static;
  public
    class function CheckForUpdate: TUpdateInfo; static;
    class function CurrentVersion: string; static;
    class procedure DownloadAndRun(const Info: TUpdateInfo; Log: TStrings); static;
  end;

implementation

uses
  Winapi.Windows,
  Winapi.ShellAPI,
  System.SysUtils,
  System.IOUtils,
  System.IniFiles,
  System.JSON,
  System.Net.HttpClient,
  System.Math,
  System.Hash,
  System.StrUtils;

class function TAutoUpdater.CheckForUpdate: TUpdateInfo;
var
  Json: TJSONObject;
  ManifestUrl: string;
  ManifestText: string;
begin
  Result.Available := False;
  Result.CurrentVersion := GetApplicationVersion;

  ManifestUrl := GetManifestUrl;
  if ManifestUrl = '' then
    raise Exception.Create('URL manifest aggiornamenti non configurato.');

  ManifestText := ReadManifestText(ManifestUrl);
  Json := TJSONObject.ParseJSONValue(ManifestText) as TJSONObject;
  try
    if not Assigned(Json) then
      raise Exception.Create('Manifest aggiornamenti non valido.');

    Result.LatestVersion := Json.GetValue<string>('version', '');
    Result.Url := Json.GetValue<string>('url', '');
    Result.Sha256 := Json.GetValue<string>('sha256', '');
    Result.Notes := Json.GetValue<string>('notes', '');

    if Result.LatestVersion = '' then
      raise Exception.Create('Manifest aggiornamenti senza versione.');
    if Result.Url = '' then
      raise Exception.Create('Manifest aggiornamenti senza percorso installer.');

    Result.Available := CompareVersions(Result.LatestVersion, Result.CurrentVersion) > 0;
  finally
    Json.Free;
  end;
end;

class function TAutoUpdater.CurrentVersion: string;
begin
  Result := GetApplicationVersion;
end;

class function TAutoUpdater.CompareVersions(const Left, Right: string): Integer;
var
  LeftParts: TArray<string>;
  RightParts: TArray<string>;
  I: Integer;
  LeftValue: Integer;
  RightValue: Integer;
begin
  Result := 0;
  LeftParts := Left.Split(['.']);
  RightParts := Right.Split(['.']);

  for I := 0 to Max(Length(LeftParts), Length(RightParts)) - 1 do
  begin
    if I < Length(LeftParts) then
      LeftValue := StrToIntDef(LeftParts[I], 0)
    else
      LeftValue := 0;

    if I < Length(RightParts) then
      RightValue := StrToIntDef(RightParts[I], 0)
    else
      RightValue := 0;

    if LeftValue > RightValue then
      Exit(1);
    if LeftValue < RightValue then
      Exit(-1);
  end;
end;

class procedure TAutoUpdater.DownloadAndRun(const Info: TUpdateInfo; Log: TStrings);
var
  Client: THTTPClient;
  Response: IHTTPResponse;
  DownloadFile: string;
  SourceFile: string;
  LogFile: string;
  Stream: TFileStream;
  Hash: string;
begin
  if Info.Url = '' then
    raise Exception.Create('URL installer aggiornamento non impostato.');

  DownloadFile := TPath.Combine(TPath.GetTempPath,
    'ImportNatModelsNextSetup-' + Info.LatestVersion + '.exe');

  Log.Add('Scarico aggiornamento: ' + Info.Url);
  if IsHttpUrl(Info.Url) then
  begin
    Client := THTTPClient.Create;
    try
      Stream := TFileStream.Create(DownloadFile, fmCreate);
      try
        Response := Client.Get(Info.Url, Stream);
      finally
        Stream.Free;
      end;

      if Response.StatusCode <> 200 then
        raise Exception.CreateFmt('Download aggiornamento non riuscito. HTTP %d',
          [Response.StatusCode]);
    finally
      Client.Free;
    end;
  end
  else
  begin
    SourceFile := LocalPathFromUrl(Info.Url);
    if not TFile.Exists(SourceFile) then
      raise Exception.Create('Installer aggiornamento non trovato: ' + SourceFile);
    TFile.Copy(SourceFile, DownloadFile, True);
  end;

  if Info.Sha256 <> '' then
  begin
    Hash := Sha256File(DownloadFile);
    if not SameText(Hash, Info.Sha256) then
      raise Exception.Create('Controllo SHA256 aggiornamento non riuscito.');
  end;

  LogFile := TPath.Combine(TPath.GetTempPath,
    'ImportNatModelsNextUpdate-' + Info.LatestVersion + '.log');

  Log.Add('Avvio installer aggiornamento...');
  Log.Add('Log installer: ' + LogFile);
  if ShellExecute(0, 'runas', PChar(DownloadFile),
    PChar('/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /CLOSEAPPLICATIONS ' +
      '/FORCECLOSEAPPLICATIONS /LOG="' + LogFile + '"'),
    nil, SW_SHOWNORMAL) <= 32 then
    raise Exception.Create('Avvio installer aggiornamento non riuscito.');

  ExitProcess(0);
end;

class function TAutoUpdater.GetApplicationVersion: string;
var
  Size: DWORD;
  Handle: DWORD;
  Buffer: TBytes;
  FixedInfo: PVSFixedFileInfo;
  FixedInfoSize: UINT;
begin
  Result := '0.0.0.0';
  Size := GetFileVersionInfoSize(PChar(ParamStr(0)), Handle);
  if Size = 0 then
    Exit;

  SetLength(Buffer, Size);
  if not GetFileVersionInfo(PChar(ParamStr(0)), Handle, Size, Buffer) then
    Exit;

  if VerQueryValue(Buffer, '\', Pointer(FixedInfo), FixedInfoSize) then
    Result := Format('%d.%d.%d.%d',
      [HiWord(FixedInfo.dwFileVersionMS), LoWord(FixedInfo.dwFileVersionMS),
       HiWord(FixedInfo.dwFileVersionLS), LoWord(FixedInfo.dwFileVersionLS)]);
end;

class function TAutoUpdater.GetManifestUrl: string;
var
  Ini: TIniFile;
  FileName: string;
begin
  FileName := ExtractFilePath(ParamStr(0)) + 'ImportNatModelsNext.ini';
  Ini := TIniFile.Create(FileName);
  try
    Result := Trim(Ini.ReadString('Aggiornamenti', 'ManifestUrl', ''));
  finally
    Ini.Free;
  end;
end;

class function TAutoUpdater.IsHttpUrl(const Value: string): Boolean;
begin
  Result := StartsText('http://', Value) or StartsText('https://', Value);
end;

class function TAutoUpdater.LocalPathFromUrl(const Value: string): string;
begin
  Result := Trim(Value);
  if StartsText('file:///', Result) then
  begin
    Delete(Result, 1, Length('file:///'));
    Result := StringReplace(Result, '/', PathDelim, [rfReplaceAll]);
  end
  else if StartsText('file://', Result) then
  begin
    Delete(Result, 1, Length('file:'));
    Result := StringReplace(Result, '/', PathDelim, [rfReplaceAll]);
  end;
end;

class function TAutoUpdater.ReadManifestText(const ManifestUrl: string): string;
var
  Client: THTTPClient;
  Response: IHTTPResponse;
  FileName: string;
begin
  if IsHttpUrl(ManifestUrl) then
  begin
    Client := THTTPClient.Create;
    try
      Response := Client.Get(ManifestUrl);
      if Response.StatusCode <> 200 then
        raise Exception.CreateFmt('Manifest aggiornamenti non disponibile. HTTP %d',
          [Response.StatusCode]);
      Result := Response.ContentAsString;
    finally
      Client.Free;
    end;
  end
  else
  begin
    FileName := LocalPathFromUrl(ManifestUrl);
    if not TFile.Exists(FileName) then
      raise Exception.Create('Manifest aggiornamenti non trovato: ' + FileName);
    Result := TFile.ReadAllText(FileName, TEncoding.UTF8);
  end;
end;

class function TAutoUpdater.Sha256File(const FileName: string): string;
var
  Stream: TFileStream;
begin
  Stream := TFileStream.Create(FileName, fmOpenRead or fmShareDenyWrite);
  try
    Result := THashSHA2.GetHashString(Stream);
  finally
    Stream.Free;
  end;
end;

end.
