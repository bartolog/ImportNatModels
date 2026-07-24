program ImportNatModelsNext;

uses
  Vcl.Forms,
  UMainForm in 'UMainForm.pas' {MainForm},
  ModelTypes in 'ModelTypes.pas',
  MaterialMapper in 'MaterialMapper.pas',
  NatuzziExcelReader in 'NatuzziExcelReader.pas',
  PdfHoleReader in 'PdfHoleReader.pas',
  ImportWorkflow in 'ImportWorkflow.pas',
  AlphaCamProcessor in 'AlphaCamProcessor.pas',
  DxfParser in 'scassa source\DxfParser.pas',
  DxfScassaAnalyzer in 'scassa source\DxfScassaAnalyzer.pas',
  ModelRepository in 'ModelRepository.pas',
  AppConfig in 'AppConfig.pas',
  AutoUpdater in 'AutoUpdater.pas',
  TechnicalSheetExporter in 'TechnicalSheetExporter.pas',
  UMaterialMappingForm in 'UMaterialMappingForm.pas' {MaterialMappingForm},
  AlphaCAMRouter_TLB in 'AlphaCAMRouter_TLB.pas';

{$R VersionInfo.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
