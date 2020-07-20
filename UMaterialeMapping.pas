unit UMaterialeMapping;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.ValEdit, RzCommon,
  RzForms;

type
  TfrmMaterialeMapping = class(TForm)
    vlMaterialMap: TValueListEditor;
    RzFormState1: TRzFormState;
    RzRegIniFile1: TRzRegIniFile;
    procedure RzFormState1SaveState(Sender: TObject);
    procedure RzFormState1RestoreState(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }

  public
    { Public declarations }
    Function GetMappedMaterial( aMateriale : string) : string;
  end;

var
  frmMaterialeMapping: TfrmMaterialeMapping;

implementation

{$R *.dfm}



procedure TfrmMaterialeMapping.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
       RzFormState1.Enabled := True;
       RzFormState1.RegIniFile.EraseSection('Materiali');
       RzFormState1.SaveState;
       RzFormState1.Enabled := False;


end;

function TfrmMaterialeMapping.GetMappedMaterial(aMateriale: string): string;
begin

       result :=  vlMaterialMap.Values[aMateriale];
end;

procedure TfrmMaterialeMapping.RzFormState1RestoreState(Sender: TObject);
var
 l : TStringList;
 i : Integer;
begin

    l := TStringList.Create;
    try
       RzFormState1.RegIniFile.ReadSectionValues('Materiali', l );

       for I := 0 to l.Count - 1 do
       vlMaterialMap.InsertRow(l.Names[i],l.ValueFromIndex[i],True);
    finally
      l.Free;
    end;
    RzFormState1.Enabled := False;
end;

procedure TfrmMaterialeMapping.RzFormState1SaveState(Sender: TObject);
var
 i : Integer;
begin

     for I := 1 to vlMaterialMap.RowCount - 1  do
       RzFormState1.RegIniFile.WriteString('Materiali',vlMaterialMap.Keys[i],vlMaterialMap.Values[vlMaterialMap.Keys[i]]);

end;

end.
