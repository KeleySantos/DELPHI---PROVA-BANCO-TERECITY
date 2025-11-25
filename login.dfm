object frm_Menu: Tfrm_Menu
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'BANCO TERECITY'
  ClientHeight = 358
  ClientWidth = 400
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object shp_AcessarConta: TShape
    AlignWithMargins = True
    Left = 50
    Top = 255
    Width = 137
    Height = 43
    Margins.Left = 50
    Margins.Top = 50
    Margins.Right = 50
    Margins.Bottom = 60
    Align = alLeft
    Shape = stRoundRect
    ExplicitLeft = 39
    ExplicitTop = 264
    ExplicitHeight = 41
  end
  object lbl_BankName: TLabel
    AlignWithMargins = True
    Left = 3
    Top = 40
    Width = 394
    Height = 162
    Margins.Top = 40
    Align = alTop
    Alignment = taCenter
    Caption = 'BANCO '#13#10'TERECITY'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clDarkblue
    Font.Height = -67
    Font.Name = 'Roboto Bk'
    Font.Style = []
    ParentFont = False
    ExplicitWidth = 299
  end
  object shp_CriarConta: TShape
    AlignWithMargins = True
    Left = 213
    Top = 255
    Width = 137
    Height = 43
    Margins.Left = 50
    Margins.Top = 50
    Margins.Right = 50
    Margins.Bottom = 60
    Align = alRight
    Shape = stRoundRect
    ExplicitLeft = 208
    ExplicitTop = 264
    ExplicitHeight = 41
  end
  object spdBtn_AcessarConta: TSpeedButton
    Left = 50
    Top = 255
    Width = 137
    Height = 43
    Caption = 'Acessar Conta'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNone
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    OnClick = spdBtn_AcessarContaClick
  end
  object spdBtn_CriarConta: TSpeedButton
    Left = 213
    Top = 255
    Width = 137
    Height = 43
    Caption = 'Criar Conta'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    OnClick = spdBtn_CriarContaClick
  end
end
