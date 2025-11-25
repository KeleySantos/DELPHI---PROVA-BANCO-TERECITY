object frm_SaqueDeposito: Tfrm_SaqueDeposito
  Left = 0
  Top = 0
  Caption = 'Saque / Dep'#243'sito'
  ClientHeight = 475
  ClientWidth = 491
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object lbl_Saldo: TLabel
    AlignWithMargins = True
    Left = 100
    Top = 45
    Width = 291
    Height = 48
    Margins.Left = 100
    Margins.Top = 45
    Margins.Right = 100
    Margins.Bottom = 0
    Align = alTop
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
  object lbl_SaldoNum: TLabel
    AlignWithMargins = True
    Left = 40
    Top = 93
    Width = 411
    Height = 48
    Margins.Left = 40
    Margins.Top = 0
    Margins.Right = 40
    Margins.Bottom = 10
    Align = alTop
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
  object shp_Sair: TShape
    AlignWithMargins = True
    Left = 140
    Top = 404
    Width = 211
    Height = 41
    Margins.Left = 140
    Margins.Top = 10
    Margins.Right = 140
    Margins.Bottom = 30
    Align = alBottom
    Shape = stRoundRect
    ExplicitLeft = 209
    ExplicitTop = 359
    ExplicitWidth = 206
  end
  object shp_SacarDepositar: TShape
    AlignWithMargins = True
    Left = 140
    Top = 282
    Width = 211
    Height = 41
    Margins.Left = 140
    Margins.Top = 10
    Margins.Right = 140
    Margins.Bottom = 10
    Align = alBottom
    Shape = stRoundRect
    ExplicitLeft = 217
    ExplicitTop = 359
    ExplicitWidth = 206
  end
  object shp_ExibirSaldo: TShape
    AlignWithMargins = True
    Left = 140
    Top = 343
    Width = 211
    Height = 41
    Margins.Left = 140
    Margins.Top = 10
    Margins.Right = 140
    Margins.Bottom = 10
    Align = alBottom
    Shape = stRoundRect
    ExplicitLeft = 225
    ExplicitTop = 359
    ExplicitWidth = 206
  end
  object spdBtn_DepositarSacar: TSpeedButton
    Left = 140
    Top = 281
    Width = 211
    Height = 42
    Caption = 'Depositar'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    OnClick = spdBtn_DepositarSacarClick
  end
  object spdBtn_Sair: TSpeedButton
    Left = 140
    Top = 404
    Width = 211
    Height = 42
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
  object spdBtn_ExibirSaldo: TSpeedButton
    Left = 140
    Top = 342
    Width = 211
    Height = 42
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
  object lbl_VlSaqueDeposito: TLabel
    Left = 140
    Top = 173
    Width = 110
    Height = 21
    Alignment = taCenter
    Caption = 'Informe o valor:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object nbx_Valor: TNumberBox
    Left = 140
    Top = 200
    Width = 209
    Height = 29
    Alignment = taCenter
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    Mode = nbmCurrency
    ParentFont = False
    TabOrder = 0
  end
end
