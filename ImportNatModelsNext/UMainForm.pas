unit UMainForm;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.UITypes,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.StdCtrls,
  Vcl.CheckLst,
  Vcl.ComCtrls,
  Vcl.Dialogs,
  dxLayoutControl,
  dxLayoutContainer,
  dxLayoutLookAndFeels,
  cxClasses,
  cxControls,
  cxGraphics,
  cxLookAndFeels,
  cxLookAndFeelPainters,
  cxContainer,
  cxEdit,
  cxTextEdit,
  cxDropDownEdit,
  cxMemo,
  cxButtons,
  cxCheckBox,
  cxLabel,
  System.IniFiles,
  dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray,
  dxSkinVisualStudio2013Dark,
  ModelTypes,
  ImportWorkflow,
  ModelRepository,
  UMaterialMappingForm,
  AutoUpdater,
  AppConfig, Vcl.Menus, dxLayoutcxEditAdapters, dxLayoutControlAdapters,
  cxMaskEdit;

type
  TMainForm = class(TForm)
    OpenDialog: TOpenDialog;
    FileDialog: TFileOpenDialog;
    layoutMain: TdxLayoutControl;
    lblTitle: TcxLabel;
    lblSubtitle: TcxLabel;
    edtModel: TcxTextEdit;
    btnMaterials: TcxButton;
    chkAppendModel: TcxCheckBox;
    chkReplaceMaterials: TcxCheckBox;
    edtReplaceMaterials: TcxTextEdit;
    btnSelectMaterials: TcxButton;
    cboSkin: TcxComboBox;
    edtExcel: TcxTextEdit;
    btnExcel: TcxButton;
    edtDxf: TcxTextEdit;
    btnDxf: TcxButton;
    edtOutput: TcxTextEdit;
    btnOutput: TcxButton;
    btnPreview: TcxButton;
    btnAlphaCam: TcxButton;
    btnExportSheet: TcxButton;
    btnDatabase: TcxButton;
    btnUpdates: TcxButton;
    memLog: TcxMemo;
    statusMain: TStatusBar;
    layoutRoot: TdxLayoutGroup;
    layoutHeader: TdxLayoutGroup;
    layoutTitle: TdxLayoutItem;
    layoutSubtitle: TdxLayoutItem;
    layoutInputs: TdxLayoutGroup;
    layoutTopInput: TdxLayoutGroup;
    layoutModel: TdxLayoutItem;
    layoutMaterials: TdxLayoutItem;
    layoutAppend: TdxLayoutItem;
    layoutReplaceMaterials: TdxLayoutItem;
    layoutReplaceMaterialsText: TdxLayoutItem;
    layoutSelectMaterials: TdxLayoutItem;
    layoutSkin: TdxLayoutItem;
    layoutTopSpacer: TdxLayoutGroup;
    layoutFiles: TdxLayoutGroup;
    layoutExcelRow: TdxLayoutGroup;
    layoutExcel: TdxLayoutItem;
    layoutExcelButton: TdxLayoutItem;
    layoutDxfRow: TdxLayoutGroup;
    layoutDxf: TdxLayoutItem;
    layoutDxfButton: TdxLayoutItem;
    layoutOutputRow: TdxLayoutGroup;
    layoutOutput: TdxLayoutItem;
    layoutOutputButton: TdxLayoutItem;
    layoutActions: TdxLayoutGroup;
    layoutPreview: TdxLayoutItem;
    layoutAlphaCam: TdxLayoutItem;
    layoutExport: TdxLayoutItem;
    layoutDatabase: TdxLayoutItem;
    layoutUpdates: TdxLayoutItem;
    layoutActionSpacer: TdxLayoutGroup;
    layoutLog: TdxLayoutGroup;
    layoutLogMemo: TdxLayoutItem;
    dxLayoutLookAndFeelList1: TdxLayoutLookAndFeelList;
    dxLayoutCxLookAndFeel1: TdxLayoutCxLookAndFeel;
    lookAndFeelController: TcxLookAndFeelController;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure btnDxfClick(Sender: TObject);
    procedure btnOutputClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnAlphaCamClick(Sender: TObject);
    procedure btnExportSheetClick(Sender: TObject);
    procedure btnDatabaseClick(Sender: TObject);
    procedure btnUpdatesClick(Sender: TObject);
    procedure btnMaterialsClick(Sender: TObject);
    procedure btnSelectMaterialsClick(Sender: TObject);
    procedure cboSkinPropertiesEditValueChanged(Sender: TObject);
  private
    FWorkflow: TImportWorkflow;
    FModel: TModel;
    FLoadingSkin: Boolean;
    procedure ApplySkin(const DisplayName: string);
    function BuildRequest(ValidateReplaceMaterials: Boolean = True; ValidateOutput: Boolean = True): TImportRequest;
    function ConfigFileName: string;
    function DisplayNameToSkinName(const DisplayName: string): string;
    function MaterialListText(Materials: TStrings): string;
    procedure LoadSkin;
    procedure SaveSkin(const DisplayName: string);
    procedure SelectFolder(Target: TcxTextEdit);
    procedure UpdateStatusBar;
    procedure UpdateValidationState;
  end;

var
  MainForm: TMainForm;

implementation

{$R *.dfm}

procedure TMainForm.ApplySkin(const DisplayName: string);
begin
  lookAndFeelController.NativeStyle := False;
  lookAndFeelController.Kind := lfOffice11;
  lookAndFeelController.SkinName := DisplayNameToSkinName(DisplayName);
end;

procedure TMainForm.btnDxfClick(Sender: TObject);
begin
  SelectFolder(edtDxf);
end;

procedure TMainForm.btnAlphaCamClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  try
    try
      FWorkflow.ProcessAlphaCam(BuildRequest, FModel, memLog.Lines);
    except
      on E: Exception do
        memLog.Lines.Add('ERRORE: ' + E.Message);
    end;
  finally
    Screen.Cursor := crDefault;
    UpdateValidationState;
  end;
end;

procedure TMainForm.btnDatabaseClick(Sender: TObject);
var
  Request: TImportRequest;
begin
  Screen.Cursor := crHourGlass;
  try
    try
      Request := BuildRequest;
      try
        FWorkflow.RegisterDatabase(Request, FModel, memLog.Lines);
      except
        on E: ERegistrationQuantityMismatch do
        begin
          Screen.Cursor := crDefault;
          if MessageDlg(
            E.Message + #13#10#13#10 +
            'Questa anomalia puo dipendere da una dima sdoppiata e specchiata. ' +
            'Ignorare la discordanza e procedere comunque con la registrazione?',
            mtWarning, [mbYes, mbNo], 0) <> mrYes then
          begin
            memLog.Lines.Add('Registrazione annullata: quantita discordante non ignorata.');
            Exit;
          end;
          Screen.Cursor := crHourGlass;
          memLog.Lines.Add(
            'Conferma utente: le discordanze di quantita saranno ignorate.');
          FWorkflow.RegisterDatabase(Request, FModel, memLog.Lines, True);
        end;
      end;
    except
      on E: Exception do
        memLog.Lines.Add('ERRORE: ' + E.Message);
    end;
  finally
    Screen.Cursor := crDefault;
    UpdateValidationState;
  end;
end;

procedure TMainForm.btnExportSheetClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  try
    try
      FWorkflow.ExportTechnicalSheet(BuildRequest, FModel, memLog.Lines);
    except
      on E: Exception do
        memLog.Lines.Add('ERRORE: ' + E.Message);
    end;
  finally
    Screen.Cursor := crDefault;
    UpdateValidationState;
  end;
end;

procedure TMainForm.btnUpdatesClick(Sender: TObject);
var
  Info: TUpdateInfo;
begin
  Screen.Cursor := crHourGlass;
  try
    try
      memLog.Lines.Add('Controllo aggiornamenti...');
      Info := TAutoUpdater.CheckForUpdate;
      if not Info.Available then
      begin
        memLog.Lines.Add(Format('Nessun aggiornamento disponibile. Versione corrente: %s',
          [Info.CurrentVersion]));
        Exit;
      end;

      if MessageDlg(Format('Disponibile versione %s.'#13#10#13#10'%s'#13#10#13#10'Scaricare e avviare l''aggiornamento?',
        [Info.LatestVersion, Info.Notes]), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      begin
        TAutoUpdater.DownloadAndRun(Info, memLog.Lines);
        Application.Terminate;
      end;
    except
      on E: Exception do
        memLog.Lines.Add('ERRORE aggiornamenti: ' + E.Message);
    end;
  finally
    Screen.Cursor := crDefault;
    UpdateValidationState;
  end;
end;

procedure TMainForm.btnMaterialsClick(Sender: TObject);
var
  Form: TMaterialMappingForm;
begin
  Form := TMaterialMappingForm.Create(Self);
  try
    Form.FileName := MaterialMappingFileName;
    Form.ShowModal;
  finally
    Form.Free;
  end;
end;

procedure TMainForm.btnSelectMaterialsClick(Sender: TObject);
var
  Dialog: TForm;
  List: TCheckListBox;
  BtnOk: TButton;
  BtnCancel: TButton;
  Materials: TStringList;
  Existing: TStringList;
  I: Integer;
  Part: TPart;
begin
  Screen.Cursor := crHourGlass;
  try
    try
      if FModel.PartCount = 0 then
        FWorkflow.Preview(BuildRequest(False, False), FModel, memLog.Lines);
    except
      on E: Exception do
      begin
        memLog.Lines.Add('ERRORE materiali: ' + E.Message);
        Exit;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
    UpdateValidationState;
  end;

  Materials := TStringList.Create;
  Existing := TStringList.Create;
  Dialog := TForm.Create(Self);
  try
    Materials.Sorted := True;
    Materials.Duplicates := dupIgnore;
    Existing.StrictDelimiter := True;
    Existing.Delimiter := ',';
    Existing.DelimitedText := edtReplaceMaterials.Text;

    for I := 0 to FModel.PartCount - 1 do
    begin
      Part := FModel.Parts[I];
      if Trim(Part.Material) <> '' then
        Materials.Add(Part.Material);
    end;

    Dialog.Caption := 'Materiali da sostituire';
    Dialog.Position := poOwnerFormCenter;
    Dialog.BorderStyle := bsDialog;
    Dialog.ClientWidth := 340;
    Dialog.ClientHeight := 390;

    List := TCheckListBox.Create(Dialog);
    List.Parent := Dialog;
    List.Align := alTop;
    List.Height := 330;
    List.Items.Assign(Materials);
    for I := 0 to List.Items.Count - 1 do
      List.Checked[I] := Existing.IndexOf(List.Items[I]) >= 0;

    BtnOk := TButton.Create(Dialog);
    BtnOk.Parent := Dialog;
    BtnOk.Caption := 'OK';
    BtnOk.ModalResult := mrOk;
    BtnOk.Left := 170;
    BtnOk.Top := 350;
    BtnOk.Width := 75;

    BtnCancel := TButton.Create(Dialog);
    BtnCancel.Parent := Dialog;
    BtnCancel.Caption := 'Annulla';
    BtnCancel.ModalResult := mrCancel;
    BtnCancel.Left := 255;
    BtnCancel.Top := 350;
    BtnCancel.Width := 75;

    if Dialog.ShowModal = mrOk then
    begin
      Existing.Clear;
      for I := 0 to List.Items.Count - 1 do
        if List.Checked[I] then
          Existing.Add(List.Items[I]);
      edtReplaceMaterials.Text := MaterialListText(Existing);
      chkReplaceMaterials.Checked := edtReplaceMaterials.Text <> '';
    end;
  finally
    Dialog.Free;
    Existing.Free;
    Materials.Free;
  end;
end;

procedure TMainForm.btnExcelClick(Sender: TObject);
begin
  OpenDialog.Filter := 'Excel (*.xlsx)|*.xlsx|Tutti i file (*.*)|*.*';
  if OpenDialog.Execute then
    edtExcel.Text := OpenDialog.FileName;
end;

procedure TMainForm.btnOutputClick(Sender: TObject);
begin
  SelectFolder(edtOutput);
end;

procedure TMainForm.btnPreviewClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  try
    try
      FWorkflow.Preview(BuildRequest, FModel, memLog.Lines);
    except
      on E: Exception do
        memLog.Lines.Add('ERRORE: ' + E.Message);
    end;
  finally
    Screen.Cursor := crDefault;
    UpdateValidationState;
  end;
end;

procedure TMainForm.cboSkinPropertiesEditValueChanged(Sender: TObject);
begin
  if FLoadingSkin then
    Exit;

  ApplySkin(cboSkin.Text);
  SaveSkin(cboSkin.Text);
end;

function TMainForm.BuildRequest(ValidateReplaceMaterials: Boolean; ValidateOutput: Boolean): TImportRequest;
begin
  Result.ModelCode := Trim(edtModel.Text);
  Result.ExcelFile := Trim(edtExcel.Text);
  Result.DxfFolder := Trim(edtDxf.Text);
  Result.OutputFolder := Trim(edtOutput.Text);
  Result.MaterialMapFile := MaterialMappingFileName;
  Result.Database := LoadDatabaseConfig;
  Result.AppendToExistingModel := chkAppendModel.Checked;
  Result.ReplaceSelectedMaterials := chkReplaceMaterials.Checked;
  Result.SelectedMaterials := Trim(edtReplaceMaterials.Text);

  if Result.ReplaceSelectedMaterials then
    Result.AppendToExistingModel := False;

  if Result.ModelCode = '' then
    raise Exception.Create('Inserisci il modello.');
  if Result.ExcelFile = '' then
    raise Exception.Create('Seleziona la scheda tecnica Excel.');
  if Result.DxfFolder = '' then
    raise Exception.Create('Seleziona la cartella DXF.');
  if ValidateOutput and (Result.OutputFolder = '') then
    raise Exception.Create('Seleziona la cartella output.');
  if ValidateReplaceMaterials and Result.ReplaceSelectedMaterials and (Result.SelectedMaterials = '') then
    raise Exception.Create('Inserisci almeno un materiale da sostituire.');
end;

function TMainForm.ConfigFileName: string;
begin
  Result := ExtractFilePath(ParamStr(0)) + 'ImportNatModelsNext.ini';
end;

function TMainForm.DisplayNameToSkinName(const DisplayName: string): string;
begin
  if SameText(DisplayName, 'Scuro tecnico') then
    Result := 'VisualStudio2013Dark'
  else if SameText(DisplayName, 'Grigio contrasto') then
    Result := 'Office2019DarkGray'
  else
    Result := 'Office2019Colorful';
end;

procedure TMainForm.FormCreate(Sender: TObject);
begin
  FWorkflow := TImportWorkflow.Create;
  FModel := TModel.Create;
  LoadSkin;
  btnUpdates.Caption := 'Info  v' + TAutoUpdater.CurrentVersion;
  btnUpdates.Hint := 'Informazioni versione e controllo aggiornamenti';
  btnUpdates.ShowHint := True;
  UpdateValidationState;
end;

procedure TMainForm.FormDestroy(Sender: TObject);
begin
  FModel.Free;
  FWorkflow.Free;
end;

procedure TMainForm.LoadSkin;
var
  Ini: TIniFile;
  Skin: string;
begin
  FLoadingSkin := True;
  try
    Ini := TIniFile.Create(ConfigFileName);
    try
      Skin := Ini.ReadString('Interfaccia', 'Skin', 'Chiaro professionale');
    finally
      Ini.Free;
    end;

    if cboSkin.Properties.Items.IndexOf(Skin) < 0 then
      Skin := 'Chiaro professionale';

    cboSkin.Text := Skin;
    ApplySkin(Skin);
  finally
    FLoadingSkin := False;
  end;
end;

function TMainForm.MaterialListText(Materials: TStrings): string;
var
  I: Integer;
begin
  Result := '';
  for I := 0 to Materials.Count - 1 do
  begin
    if Trim(Materials[I]) = '' then
      Continue;
    if Result <> '' then
      Result := Result + ',';
    Result := Result + Trim(Materials[I]);
  end;
end;

procedure TMainForm.SaveSkin(const DisplayName: string);
var
  Ini: TIniFile;
begin
  Ini := TIniFile.Create(ConfigFileName);
  try
    Ini.WriteString('Interfaccia', 'Skin', DisplayName);
  finally
    Ini.Free;
  end;
end;

procedure TMainForm.SelectFolder(Target: TcxTextEdit);
begin
  FileDialog.Options := [fdoPickFolders];
  if FileDialog.Execute then
    Target.Text := FileDialog.FileName;
end;

procedure TMainForm.UpdateStatusBar;
var
  Db: TDatabaseConfig;
begin
  Db := LoadDatabaseConfig;
  statusMain.SimpleText := Format('Database: %s:%d / %s    Utente: %s',
    [Db.Server, Db.Port, Db.Database, Db.Username]);
end;

procedure TMainForm.UpdateValidationState;
var
  Blocked: Boolean;
begin
  Blocked := FWorkflow.PreviewCompleted and FWorkflow.HasBlockingAnomalies;
  btnAlphaCam.Enabled := not Blocked;
  btnExportSheet.Enabled := not Blocked;
  btnDatabase.Enabled := not Blocked;

  if Blocked then
  begin
    memLog.Style.Color := $00E8E8FF;
    memLog.Style.TextColor := clMaroon;
    statusMain.SimpleText :=
      'OPERAZIONI BLOCCATE: correggere le anomalie indicate nel log e rieseguire l''anteprima.';
  end
  else if FWorkflow.PreviewCompleted then
  begin
    memLog.Style.Color := $00E8F8E8;
    memLog.Style.TextColor := $00406000;
    statusMain.SimpleText := Format(
      'ANTEPRIMA OK: %d versioni, %d parti. Nessuna anomalia bloccante.',
      [FModel.VersionCount, FModel.PartCount]);
  end
  else
  begin
    memLog.Style.Color := clDefault;
    memLog.Style.TextColor := clDefault;
    UpdateStatusBar;
  end;

  if FWorkflow.PreviewCompleted then
  begin
    memLog.SelStart := Length(memLog.Text);
    memLog.SelLength := 0;
    memLog.Perform(EM_SCROLLCARET, 0, 0);
  end;
end;

end.
