#define MyAppName "Import Nat Models Next"
#define MyAppPublisher "Artigianato"
#define MyAppExeName "ImportNatModelsNext.exe"
#define MyAppExePath "..\" + MyAppExeName
#define MyAppVersion GetVersionNumbersString(MyAppExePath)

[Setup]
AppId={{7A540D89-8DF8-4D2D-9F21-38CC0FA3E116}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\ImportNatModelsNext
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
OutputDir=..\dist
OutputBaseFilename=ImportNatModelsNextSetup
Compression=lzma
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin

[Files]
Source: "..\ImportNatModelsNext.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\libxl.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\ImportNatModelsNext.ini"; DestDir: "{app}"; Flags: onlyifdoesntexist
Source: "..\Database.ini"; DestDir: "{app}"; Flags: onlyifdoesntexist
Source: "..\MaterialeMapping.ini"; DestDir: "{app}"; Flags: onlyifdoesntexist

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Crea collegamento sul desktop"; GroupDescription: "Collegamenti:"

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Avvia {#MyAppName}"; Flags: nowait postinstall skipifsilent
Filename: "{app}\{#MyAppExeName}"; Flags: nowait skipifnotsilent
