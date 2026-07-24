object MainForm: TMainForm
  Left = 0
  Top = 0
  Caption = 'Import Nat Models Next'
  ClientHeight = 700
  ClientWidth = 1040
  Color = 15790320
  Constraints.MinHeight = 640
  Constraints.MinWidth = 960
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 17
  object layoutMain: TdxLayoutControl
    Left = 0
    Top = 0
    Width = 1040
    Height = 700
    Align = alClient
    TabOrder = 0
    LayoutLookAndFeel = dxLayoutCxLookAndFeel1
    object lblTitle: TcxLabel
      Left = 13
      Top = 13
      Caption = 'Importazione modelli Natuzzi'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = 2105376
      Style.Font.Height = -23
      Style.Font.Name = 'Segoe UI Semibold'
      Style.Font.Style = []
      Style.TextColor = 2105376
      Style.IsFontAssigned = True
      TabOrder = 0
      Transparent = True
    end
    object lblSubtitle: TcxLabel
      Left = 13
      Top = 56
      Caption = 
        'Leggi la scheda tecnica, prepara i file ALPHACAM, esporta Excel ' +
        'e registra il modello.'
      Style.TextColor = 6316128
      TabOrder = 1
      Transparent = True
    end
    object edtModel: TcxTextEdit
      Left = 120
      Top = 108
      TabOrder = 2
      Width = 160
    end
    object btnMaterials: TcxButton
      Left = 878
      Top = 310
      Width = 120
      Height = 36
      Caption = 'Mappatura...'
      LookAndFeel.NativeStyle = False
      TabOrder = 18
      OnClick = btnMaterialsClick
    end
    object chkAppendModel: TcxCheckBox
      Left = 288
      Top = 108
      Caption = 'Aggiorna modello esistente'
      TabOrder = 3
      Transparent = True
    end
    object chkReplaceMaterials: TcxCheckBox
      Left = 477
      Top = 108
      Caption = 'Sostituisci materiali'
      TabOrder = 4
      Transparent = True
    end
    object edtReplaceMaterials: TcxTextEdit
      Left = 730
      Top = 108
      Properties.ReadOnly = True
      TabOrder = 5
      Width = 180
    end
    object btnSelectMaterials: TcxButton
      Left = 918
      Top = 108
      Width = 94
      Height = 25
      Caption = 'Seleziona...'
      LookAndFeel.NativeStyle = False
      TabOrder = 6
      OnClick = btnSelectMaterialsClick
    end
    object cboSkin: TcxComboBox
      Left = 842
      Top = 54
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Chiaro professionale'
        'Scuro tecnico'
        'Grigio contrasto')
      Properties.OnEditValueChanged = cboSkinPropertiesEditValueChanged
      TabOrder = 7
      Text = 'Chiaro professionale'
      Width = 170
    end
    object edtExcel: TcxTextEdit
      Left = 120
      Top = 152
      TabOrder = 8
      Width = 784
    end
    object btnExcel: TcxButton
      Left = 912
      Top = 152
      Width = 100
      Height = 32
      Caption = 'Sfoglia...'
      LookAndFeel.NativeStyle = False
      TabOrder = 9
      OnClick = btnExcelClick
    end
    object edtDxf: TcxTextEdit
      Left = 120
      Top = 192
      TabOrder = 10
      Width = 784
    end
    object btnDxf: TcxButton
      Left = 912
      Top = 192
      Width = 100
      Height = 32
      Caption = 'Sfoglia...'
      LookAndFeel.NativeStyle = False
      TabOrder = 11
      OnClick = btnDxfClick
    end
    object edtOutput: TcxTextEdit
      Left = 120
      Top = 232
      TabOrder = 12
      Width = 784
    end
    object btnOutput: TcxButton
      Left = 912
      Top = 232
      Width = 100
      Height = 32
      Caption = 'Sfoglia...'
      LookAndFeel.NativeStyle = False
      TabOrder = 13
      OnClick = btnOutputClick
    end
    object btnPreview: TcxButton
      Left = 28
      Top = 310
      Width = 160
      Height = 36
      Caption = 'Anteprima'
      LookAndFeel.NativeStyle = False
      TabOrder = 14
      OnClick = btnPreviewClick
    end
    object btnAlphaCam: TcxButton
      Left = 196
      Top = 310
      Width = 170
      Height = 36
      Caption = 'Elabora ALPHACAM'
      LookAndFeel.NativeStyle = False
      TabOrder = 15
      OnClick = btnAlphaCamClick
    end
    object btnExportSheet: TcxButton
      Left = 374
      Top = 310
      Width = 160
      Height = 36
      Caption = 'Esporta scheda'
      LookAndFeel.NativeStyle = False
      TabOrder = 16
      OnClick = btnExportSheetClick
    end
    object btnDatabase: TcxButton
      Left = 542
      Top = 310
      Width = 170
      Height = 36
      Caption = 'Registra database'
      LookAndFeel.NativeStyle = False
      TabOrder = 17
      OnClick = btnDatabaseClick
    end
    object btnUpdates: TcxButton
      Left = 842
      Top = 13
      Width = 190
      Height = 32
      Caption = 'Info  Versione'
      LookAndFeel.NativeStyle = False
      TabOrder = 17
      OnClick = btnUpdatesClick
    end
    object memLog: TcxMemo
      Left = 28
      Top = 392
      ParentFont = False
      Properties.ScrollBars = ssBoth
      Properties.WordWrap = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Consolas'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 19
      Height = 280
      Width = 984
    end
    object layoutRoot: TdxLayoutGroup
      AlignHorz = ahClient
      AlignVert = avClient
      Hidden = True
      ShowBorder = False
      Index = -1
    end
    object layoutHeader: TdxLayoutGroup
      Parent = layoutRoot
      AlignHorz = ahClient
      AlignVert = avTop
      ShowBorder = False
      Index = 0
    end
    object layoutTitle: TdxLayoutItem
      Parent = layoutHeader
      AlignHorz = ahClient
      CaptionOptions.Visible = False
      Control = lblTitle
      ControlOptions.OriginalHeight = 35
      ControlOptions.OriginalWidth = 320
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object layoutSubtitle: TdxLayoutItem
      Parent = layoutHeader
      AlignHorz = ahClient
      CaptionOptions.Visible = False
      Control = lblSubtitle
      ControlOptions.OriginalHeight = 21
      ControlOptions.OriginalWidth = 610
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object layoutUpdates: TdxLayoutItem
      Parent = layoutHeader
      AlignHorz = ahRight
      CaptionOptions.Visible = False
      Control = btnUpdates
      ControlOptions.OriginalHeight = 32
      ControlOptions.OriginalWidth = 190
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object layoutInputs: TdxLayoutGroup
      Parent = layoutRoot
      AlignHorz = ahClient
      AlignVert = avTop
      CaptionOptions.Text = 'Dati modello'
      Index = 1
    end
    object layoutTopInput: TdxLayoutGroup
      Parent = layoutInputs
      AlignHorz = ahClient
      AlignVert = avTop
      CaptionOptions.Visible = False
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object layoutModel: TdxLayoutItem
      Parent = layoutTopInput
      AlignHorz = ahLeft
      CaptionOptions.Text = 'Modello'
      Control = edtModel
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 160
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object layoutMaterials: TdxLayoutItem
      Parent = layoutActions
      AlignHorz = ahLeft
      CaptionOptions.Visible = False
      Control = btnMaterials
      ControlOptions.OriginalHeight = 36
      ControlOptions.OriginalWidth = 120
      ControlOptions.ShowBorder = False
      Index = 4
    end
    object layoutAppend: TdxLayoutItem
      Parent = layoutTopInput
      AlignHorz = ahLeft
      CaptionOptions.Visible = False
      Control = chkAppendModel
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 183
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object layoutReplaceMaterials: TdxLayoutItem
      Parent = layoutTopInput
      AlignHorz = ahLeft
      CaptionOptions.Visible = False
      Control = chkReplaceMaterials
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 140
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object layoutReplaceMaterialsText: TdxLayoutItem
      Parent = layoutTopInput
      AlignHorz = ahLeft
      CaptionOptions.Text = 'Materiali'
      Control = edtReplaceMaterials
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 180
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object layoutSelectMaterials: TdxLayoutItem
      Parent = layoutTopInput
      AlignHorz = ahLeft
      CaptionOptions.Visible = False
      Control = btnSelectMaterials
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 94
      ControlOptions.ShowBorder = False
      Index = 4
    end
    object layoutSkin: TdxLayoutItem
      Parent = layoutHeader
      AlignHorz = ahRight
      CaptionOptions.Text = 'Tema'
      Control = cboSkin
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 170
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object layoutTopSpacer: TdxLayoutGroup
      Parent = layoutTopInput
      AlignHorz = ahClient
      CaptionOptions.Visible = False
      ShowBorder = False
      Index = 6
    end
    object layoutFiles: TdxLayoutGroup
      Parent = layoutInputs
      AlignHorz = ahClient
      CaptionOptions.Visible = False
      ShowBorder = False
      Index = 1
    end
    object layoutExcelRow: TdxLayoutGroup
      Parent = layoutFiles
      AlignHorz = ahClient
      CaptionOptions.Visible = False
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 0
    end
    object layoutExcel: TdxLayoutItem
      Parent = layoutExcelRow
      AlignHorz = ahClient
      CaptionOptions.Text = 'Scheda tecnica'
      Control = edtExcel
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 790
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object layoutExcelButton: TdxLayoutItem
      Parent = layoutExcelRow
      AlignHorz = ahRight
      CaptionOptions.Visible = False
      Control = btnExcel
      ControlOptions.OriginalHeight = 32
      ControlOptions.OriginalWidth = 100
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object layoutDxfRow: TdxLayoutGroup
      Parent = layoutFiles
      AlignHorz = ahClient
      CaptionOptions.Visible = False
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 1
    end
    object layoutDxf: TdxLayoutItem
      Parent = layoutDxfRow
      AlignHorz = ahClient
      CaptionOptions.Text = 'Cartella DXF'
      Control = edtDxf
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 790
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object layoutDxfButton: TdxLayoutItem
      Parent = layoutDxfRow
      AlignHorz = ahRight
      CaptionOptions.Visible = False
      Control = btnDxf
      ControlOptions.OriginalHeight = 32
      ControlOptions.OriginalWidth = 100
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object layoutOutputRow: TdxLayoutGroup
      Parent = layoutFiles
      AlignHorz = ahClient
      CaptionOptions.Visible = False
      LayoutDirection = ldHorizontal
      ShowBorder = False
      Index = 2
    end
    object layoutOutput: TdxLayoutItem
      Parent = layoutOutputRow
      AlignHorz = ahClient
      CaptionOptions.Text = 'Cartella output'
      Control = edtOutput
      ControlOptions.OriginalHeight = 25
      ControlOptions.OriginalWidth = 790
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object layoutOutputButton: TdxLayoutItem
      Parent = layoutOutputRow
      AlignHorz = ahRight
      CaptionOptions.Visible = False
      Control = btnOutput
      ControlOptions.OriginalHeight = 32
      ControlOptions.OriginalWidth = 100
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object layoutActions: TdxLayoutGroup
      Parent = layoutRoot
      AlignHorz = ahClient
      AlignVert = avTop
      CaptionOptions.Text = 'Azioni'
      LayoutDirection = ldHorizontal
      Index = 2
    end
    object layoutPreview: TdxLayoutItem
      Parent = layoutActions
      AlignHorz = ahLeft
      CaptionOptions.Visible = False
      Control = btnPreview
      ControlOptions.OriginalHeight = 36
      ControlOptions.OriginalWidth = 160
      ControlOptions.ShowBorder = False
      Index = 0
    end
    object layoutAlphaCam: TdxLayoutItem
      Parent = layoutActions
      AlignHorz = ahLeft
      CaptionOptions.Visible = False
      Control = btnAlphaCam
      ControlOptions.OriginalHeight = 36
      ControlOptions.OriginalWidth = 170
      ControlOptions.ShowBorder = False
      Index = 1
    end
    object layoutExport: TdxLayoutItem
      Parent = layoutActions
      AlignHorz = ahLeft
      CaptionOptions.Visible = False
      Control = btnExportSheet
      ControlOptions.OriginalHeight = 36
      ControlOptions.OriginalWidth = 160
      ControlOptions.ShowBorder = False
      Index = 2
    end
    object layoutDatabase: TdxLayoutItem
      Parent = layoutActions
      AlignHorz = ahLeft
      CaptionOptions.Visible = False
      Control = btnDatabase
      ControlOptions.OriginalHeight = 36
      ControlOptions.OriginalWidth = 170
      ControlOptions.ShowBorder = False
      Index = 3
    end
    object layoutActionSpacer: TdxLayoutGroup
      Parent = layoutActions
      AlignHorz = ahClient
      CaptionOptions.Visible = False
      ShowBorder = False
      Index = 5
    end
    object layoutLog: TdxLayoutGroup
      Parent = layoutRoot
      AlignHorz = ahClient
      AlignVert = avClient
      CaptionOptions.Text = 'Log'
      Index = 3
    end
    object layoutLogMemo: TdxLayoutItem
      Parent = layoutLog
      AlignHorz = ahClient
      AlignVert = avClient
      CaptionOptions.Visible = False
      Control = memLog
      ControlOptions.OriginalHeight = 289
      ControlOptions.OriginalWidth = 996
      ControlOptions.ShowBorder = False
      Index = 0
    end
  end
  object OpenDialog: TOpenDialog
    Left = 760
    Top = 24
  end
  object FileDialog: TFileOpenDialog
    FavoriteLinks = <>
    FileTypes = <>
    Options = []
    Left = 840
    Top = 24
  end
  object dxLayoutLookAndFeelList1: TdxLayoutLookAndFeelList
    Left = 920
    Top = 24
    object dxLayoutCxLookAndFeel1: TdxLayoutCxLookAndFeel
      PixelsPerInch = 96
    end
  end
  object lookAndFeelController: TcxLookAndFeelController
    Left = 984
    Top = 24
  end
  object statusMain: TStatusBar
    Left = 0
    Top = 681
    Width = 1040
    Height = 19
    Panels = <>
    SimplePanel = True
  end
end
