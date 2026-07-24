unit UMaterialMappingForm;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.StdCtrls,
  Vcl.Grids,
  Vcl.ValEdit,
  Vcl.ExtCtrls;

type
  TMaterialMappingForm = class(TForm)
    pnlHeader: TPanel;
    lblTitle: TLabel;
    lblSubtitle: TLabel;
    vlMaterials: TValueListEditor;
    pnlFooter: TPanel;
    btnAdd: TButton;
    btnDelete: TButton;
    btnSave: TButton;
    btnClose: TButton;
    procedure FormCreate(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
  private
    FFileName: string;
    procedure LoadMappings;
    procedure SaveMappings;
    procedure ConfigureGrid;
  public
    property FileName: string read FFileName write FFileName;
  end;

implementation

uses
  System.IniFiles,
  AppConfig;

{$R *.dfm}

procedure TMaterialMappingForm.btnAddClick(Sender: TObject);
begin
  vlMaterials.InsertRow('', '', True);
  vlMaterials.Row := vlMaterials.RowCount - 1;
  vlMaterials.Col := 0;
  vlMaterials.SetFocus;
end;

procedure TMaterialMappingForm.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TMaterialMappingForm.btnDeleteClick(Sender: TObject);
begin
  if vlMaterials.Row > 0 then
    vlMaterials.DeleteRow(vlMaterials.Row);
end;

procedure TMaterialMappingForm.btnSaveClick(Sender: TObject);
begin
  SaveMappings;
  ModalResult := mrOk;
end;

procedure TMaterialMappingForm.ConfigureGrid;
begin
  vlMaterials.TitleCaptions.Clear;
  vlMaterials.TitleCaptions.Add('Materiale Natuzzi');
  vlMaterials.TitleCaptions.Add('Materiale interno');
  vlMaterials.KeyOptions := [keyEdit, keyAdd, keyDelete, keyUnique];
  vlMaterials.DisplayOptions := vlMaterials.DisplayOptions + [doColumnTitles];
  vlMaterials.ColWidths[0] := 220;
  vlMaterials.ColWidths[1] := 260;
end;

procedure TMaterialMappingForm.FormCreate(Sender: TObject);
begin
  if FFileName = '' then
    FFileName := MaterialMappingFileName;
  ConfigureGrid;
  LoadMappings;
end;

procedure TMaterialMappingForm.LoadMappings;
var
  Ini: TIniFile;
  Values: TStringList;
  I: Integer;
begin
  vlMaterials.Strings.Clear;
  if not FileExists(FFileName) then
    Exit;

  Ini := TIniFile.Create(FFileName);
  Values := TStringList.Create;
  try
    Ini.ReadSectionValues('Materiali', Values);
    Values.Sort;
    for I := 0 to Values.Count - 1 do
      vlMaterials.InsertRow(Values.Names[I], Values.ValueFromIndex[I], True);
  finally
    Values.Free;
    Ini.Free;
  end;
end;

procedure TMaterialMappingForm.SaveMappings;
var
  Ini: TIniFile;
  I: Integer;
  SourceMaterial: string;
  TargetMaterial: string;
begin
  Ini := TIniFile.Create(FFileName);
  try
    Ini.EraseSection('Materiali');
    for I := 1 to vlMaterials.RowCount - 1 do
    begin
      SourceMaterial := Trim(vlMaterials.Keys[I]);
      TargetMaterial := Trim(vlMaterials.Values[SourceMaterial]);
      if (SourceMaterial <> '') and (TargetMaterial <> '') then
        Ini.WriteString('Materiali', SourceMaterial, TargetMaterial);
    end;
  finally
    Ini.Free;
  end;
end;

end.
