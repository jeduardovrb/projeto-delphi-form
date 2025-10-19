object Form_Justificativa: TForm_Justificativa
  Left = 0
  Top = 0
  Caption = 'Form_Justificativa'
  ClientHeight = 201
  ClientWidth = 447
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object BitBtn1: TBitBtn
    Left = 168
    Top = 152
    Width = 75
    Height = 25
    Caption = 'Confirmar'
    TabOrder = 1
    OnClick = BitBtn1Click
  end
  object mmJustificativa: TMemo
    Left = 24
    Top = 16
    Width = 401
    Height = 89
    Lines.Strings = (
      '')
    TabOrder = 0
  end
end
