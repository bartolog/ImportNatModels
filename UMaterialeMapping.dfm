object frmMaterialeMapping: TfrmMaterialeMapping
  Left = 0
  Top = 0
  Caption = 'Corrispondenze materiale'
  ClientHeight = 365
  ClientWidth = 279
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object vlMaterialMap: TValueListEditor
    Left = 0
    Top = 0
    Width = 279
    Height = 365
    Align = alClient
    KeyOptions = [keyEdit, keyAdd, keyDelete, keyUnique]
    TabOrder = 0
    TitleCaptions.Strings = (
      'Materiale Natuzzi'
      'Materiale nostro'
      '')
    ExplicitTop = -8
    ColWidths = (
      120
      153)
  end
  object RzFormState1: TRzFormState
    RegIniFile = RzRegIniFile1
    OnSaveState = RzFormState1SaveState
    OnRestoreState = RzFormState1RestoreState
    Left = 80
    Top = 168
  end
  object RzRegIniFile1: TRzRegIniFile
    Path = 'MaterialeMapping.ini'
    Left = 136
    Top = 192
  end
end
