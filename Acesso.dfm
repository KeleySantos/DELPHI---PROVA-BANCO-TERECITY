object frm_Login: Tfrm_Login
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'Acesso a conta'
  ClientHeight = 565
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Arial Black'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 17
  object shp_Sair: TShape
    AlignWithMargins = True
    Left = 209
    Top = 504
    Width = 206
    Height = 41
    Margins.Left = 209
    Margins.Top = 10
    Margins.Right = 209
    Margins.Bottom = 20
    Align = alBottom
    Shape = stRoundRect
    ExplicitLeft = 214
    ExplicitTop = 514
  end
  object shp_ExibirSaldo: TShape
    AlignWithMargins = True
    Left = 209
    Top = 321
    Width = 206
    Height = 41
    Margins.Left = 209
    Margins.Top = 10
    Margins.Right = 209
    Margins.Bottom = 10
    Align = alBottom
    Shape = stRoundRect
    ExplicitLeft = 208
    ExplicitTop = 320
    ExplicitWidth = 209
  end
  object shp_Sacar: TShape
    AlignWithMargins = True
    Left = 209
    Top = 382
    Width = 206
    Height = 41
    Margins.Left = 209
    Margins.Top = 10
    Margins.Right = 209
    Margins.Bottom = 10
    Align = alBottom
    Shape = stRoundRect
    ExplicitLeft = 204
    ExplicitTop = 403
  end
  object shp_Depositar: TShape
    AlignWithMargins = True
    Left = 209
    Top = 443
    Width = 206
    Height = 41
    Margins.Left = 209
    Margins.Top = 10
    Margins.Right = 209
    Margins.Bottom = 10
    Align = alBottom
    Shape = stRoundRect
    ExplicitLeft = 208
    ExplicitTop = 433
    ExplicitWidth = 209
  end
  object lbl_Saldo: TLabel
    AlignWithMargins = True
    Left = 200
    Top = 205
    Width = 224
    Height = 48
    Margins.Left = 200
    Margins.Top = 10
    Margins.Right = 200
    Margins.Bottom = 0
    Align = alBottom
    Alignment = taCenter
    Caption = 'SALDO:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -40
    Font.Name = 'Roboto Bk'
    Font.Style = []
    ParentFont = False
    ExplicitWidth = 139
  end
  object lbl_NumConta: TLabel
    AlignWithMargins = True
    Left = 30
    Top = 99
    Width = 104
    Height = 15
    Margins.Left = 30
    Margins.Right = 490
    Align = alTop
    Caption = 'N'#250'mero da conta:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    ExplicitWidth = 98
  end
  object lbl_NomeTitular: TLabel
    AlignWithMargins = True
    Left = 30
    Top = 137
    Width = 104
    Height = 15
    Margins.Left = 30
    Margins.Top = 20
    Margins.Right = 490
    Align = alTop
    Caption = 'Nome do t'#237'tular:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    ExplicitWidth = 87
  end
  object lbl_Info1: TLabel
    AlignWithMargins = True
    Left = 30
    Top = 40
    Width = 424
    Height = 26
    Margins.Left = 30
    Margins.Top = 40
    Margins.Right = 170
    Margins.Bottom = 30
    Align = alTop
    Alignment = taCenter
    Caption = 'Informe os dados da sua conta banc'#225'ria:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -23
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    ExplicitWidth = 412
  end
  object spdBtn_Depositar: TSpeedButton
    Left = 209
    Top = 443
    Width = 209
    Height = 41
    Caption = 'Depositar'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    OnClick = spdBtn_DepositarClick
  end
  object spdBtn_Sair: TSpeedButton
    Left = 209
    Top = 504
    Width = 209
    Height = 41
    Caption = 'Sair'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    OnClick = spdBtn_SairClick
  end
  object spdBtn_Sacar: TSpeedButton
    Left = 209
    Top = 382
    Width = 209
    Height = 41
    Caption = 'Sacar'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    OnClick = spdBtn_SacarClick
  end
  object spdBtn_ExibirSaldo: TSpeedButton
    Left = 206
    Top = 321
    Width = 209
    Height = 41
    Caption = 'Exibir saldo'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    OnClick = spdBtn_ExibirSaldoClick
  end
  object lbl_SaldoNum: TLabel
    AlignWithMargins = True
    Left = 40
    Top = 253
    Width = 544
    Height = 48
    Margins.Left = 40
    Margins.Top = 0
    Margins.Right = 40
    Margins.Bottom = 10
    Align = alBottom
    Alignment = taCenter
    Caption = '*******'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -40
    Font.Name = 'Roboto Bk'
    Font.Style = []
    ParentFont = False
    ExplicitWidth = 112
  end
  object edt_NomeTitular: TEdit
    Left = 144
    Top = 133
    Width = 440
    Height = 23
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowFrame
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object edt_NumConta: TMaskEdit
    Left = 144
    Top = 95
    Width = 439
    Height = 25
    EditMask = '####-#;1;_'
    MaxLength = 6
    TabOrder = 1
    Text = '    - '
  end
end
