program ImportNatModels;

uses
  madExcept,
  madLinkDisAsm,
  madListHardware,
  madListProcesses,
  madListModules,
  Vcl.Forms,
  UMain in 'UMain.pas' {MainForm},
  AlphaCAMRouter_TLB in '..\..\20.0\Imports\AlphaCAMRouter_TLB.pas',
  UModello in 'UModello.pas',
  LibXL in 'LibXL.pas',
  UMaterialeMapping in 'UMaterialeMapping.pas' {frmMaterialeMapping};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TfrmMaterialeMapping, frmMaterialeMapping);
  Application.Run;
end.
