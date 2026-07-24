unit MaterialMapper;

interface

uses
  System.SysUtils,
  System.Classes,
  System.Generics.Collections;

type
  TMaterialMapper = class
  private
    FMap: TDictionary<string, string>;
    class function FirstToken(const Value: string): string; static;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Clear;
    procedure AddOrSet(const SourceMaterial, TargetMaterial: string);
    function TryNormalize(const RawMaterial: string; out NormalizedMaterial: string): Boolean;
    function Normalize(const RawMaterial: string): string;
    procedure LoadFromIni(const FileName: string);
    procedure SaveToIni(const FileName: string);
  end;

implementation

uses
  System.IniFiles;

constructor TMaterialMapper.Create;
begin
  inherited;
  FMap := TDictionary<string, string>.Create;
end;

destructor TMaterialMapper.Destroy;
begin
  FMap.Free;
  inherited;
end;

procedure TMaterialMapper.AddOrSet(const SourceMaterial, TargetMaterial: string);
begin
  if Trim(SourceMaterial) = '' then
    Exit;
  FMap.AddOrSetValue(LowerCase(Trim(SourceMaterial)), Trim(TargetMaterial));
end;

procedure TMaterialMapper.Clear;
begin
  FMap.Clear;
end;

class function TMaterialMapper.FirstToken(const Value: string): string;
var
  P: Integer;
begin
  Result := Trim(Value);
  P := Pos(' ', Result);
  if P > 0 then
    Result := Copy(Result, 1, P - 1);
end;

procedure TMaterialMapper.LoadFromIni(const FileName: string);
const
  DefaultMaterials: array[0..8] of string = (
    'abete', 'faggio', 'compensato', 'masonite', 'truciolare',
    'multistrato', 'mdf', 'osb', 'cartoncino');
var
  Ini: TIniFile;
  Values: TStringList;
  I: Integer;
  Material: string;
begin
  Clear;
  for Material in DefaultMaterials do
    AddOrSet(Material, Material);
  AddOrSet('MULT.PI.FENOLICO', 'multistrato');

  if not FileExists(FileName) then
    Exit;

  Ini := TIniFile.Create(FileName);
  Values := TStringList.Create;
  try
    Ini.ReadSectionValues('Materiali', Values);
    for I := 0 to Values.Count - 1 do
      AddOrSet(Values.Names[I], Values.ValueFromIndex[I]);
  finally
    Values.Free;
    Ini.Free;
  end;
end;

function TMaterialMapper.Normalize(const RawMaterial: string): string;
begin
  TryNormalize(RawMaterial, Result);
end;

function TMaterialMapper.TryNormalize(const RawMaterial: string;
  out NormalizedMaterial: string): Boolean;
var
  Key: string;
  Mapped: string;
begin
  Key := LowerCase(FirstToken(RawMaterial));
  Result := FMap.TryGetValue(Key, Mapped) and (Trim(Mapped) <> '');
  if Result then
    NormalizedMaterial := LowerCase(Trim(Mapped))
  else
    NormalizedMaterial := Key;
end;

procedure TMaterialMapper.SaveToIni(const FileName: string);
var
  Ini: TIniFile;
  Pair: TPair<string, string>;
begin
  Ini := TIniFile.Create(FileName);
  try
    Ini.EraseSection('Materiali');
    for Pair in FMap do
      Ini.WriteString('Materiali', Pair.Key, Pair.Value);
  finally
    Ini.Free;
  end;
end;

end.
