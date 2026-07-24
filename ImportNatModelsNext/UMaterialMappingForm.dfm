object MaterialMappingForm: TMaterialMappingForm
  Left = 0
  Top = 0
  Caption = 'Mappatura materiali'
  ClientHeight = 520
  ClientWidth = 620
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 15
  object pnlHeader: TPanel
    Left = 0
    Top = 0
    Width = 620
    Height = 88
    Align = alTop
    BevelOuter = bvNone
    Color = 15790320
    ParentBackground = False
    TabOrder = 0
    object lblTitle: TLabel
      Left = 20
      Top = 16
      Width = 159
      Height = 25
      Caption = 'Mappatura materiali'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 2236962
      Font.Height = -19
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
    end
    object lblSubtitle: TLabel
      Left = 20
      Top = 48
      Width = 464
      Height = 15
      Caption = 'Associa il nome materiale ricevuto da Natuzzi al materiale interno usato in produzione.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 5592405
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
  end
  object vlMaterials: TValueListEditor
    Left = 20
    Top = 108
    Width = 580
    Height = 332
    Anchors = [akLeft, akTop, akRight, akBottom]
    DefaultColWidth = 240
    DefaultRowHeight = 24
    DrawingStyle = gdsGradient
    FixedColor = 15790320
    GridLineWidth = 0
    KeyOptions = [keyEdit, keyAdd, keyDelete, keyUnique]
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goEditing, goColSizing, goTabs]
    ParentColor = True
    TabOrder = 1
    TitleCaptions.Strings = (
      'Materiale Natuzzi'
      'Materiale interno')
    ColWidths = (
      220
      354)
  end
  object pnlFooter: TPanel
    Left = 0
    Top = 460
    Width = 620
    Height = 60
    Align = alBottom
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 2
    DesignSize = (
      620
      60)
    object btnAdd: TButton
      Left = 20
      Top = 16
      Width = 96
      Height = 30
      Caption = 'Aggiungi'
      TabOrder = 0
      OnClick = btnAddClick
    end
    object btnDelete: TButton
      Left = 124
      Top = 16
      Width = 96
      Height = 30
      Caption = 'Elimina'
      TabOrder = 1
      OnClick = btnDeleteClick
    end
    object btnSave: TButton
      Left = 416
      Top = 16
      Width = 84
      Height = 30
      Anchors = [akTop, akRight]
      Caption = 'Salva'
      Default = True
      TabOrder = 2
      OnClick = btnSaveClick
    end
    object btnClose: TButton
      Left = 516
      Top = 16
      Width = 84
      Height = 30
      Anchors = [akTop, akRight]
      Cancel = True
      Caption = 'Chiudi'
      TabOrder = 3
      OnClick = btnCloseClick
    end
  end
end
