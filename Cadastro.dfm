object frm_Cadastro: Tfrm_Cadastro
  Left = 0
  Top = 0
  Caption = 'Cadastrar conta'
  ClientHeight = 354
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object pnl: TPanel
    AlignWithMargins = True
    Left = 10
    Top = 10
    Width = 604
    Height = 335
    Margins.Left = 10
    Margins.Top = 10
    Margins.Right = 10
    Margins.Bottom = 0
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 602
    object lbl_NomeTitular: TLabel
      AlignWithMargins = True
      Left = 11
      Top = 100
      Width = 142
      Height = 15
      Margins.Left = 10
      Margins.Right = 450
      Align = alTop
      Alignment = taRightJustify
      Caption = 'Nome:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      ExplicitLeft = 116
      ExplicitWidth = 37
    end
    object lbl_DtNascimento: TLabel
      AlignWithMargins = True
      Left = 11
      Top = 138
      Width = 142
      Height = 15
      Margins.Left = 10
      Margins.Top = 20
      Margins.Right = 450
      Align = alTop
      Alignment = taRightJustify
      Caption = 'Data de Nascimento:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      ExplicitLeft = 37
      ExplicitWidth = 116
    end
    object lbl_Info1: TLabel
      AlignWithMargins = True
      Left = 31
      Top = 41
      Width = 402
      Height = 26
      Margins.Left = 30
      Margins.Top = 40
      Margins.Right = 170
      Margins.Bottom = 30
      Align = alTop
      Caption = 'Informe os dados para cadastro:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -23
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      ExplicitWidth = 329
    end
    object lbl_CPF: TLabel
      AlignWithMargins = True
      Left = 11
      Top = 176
      Width = 142
      Height = 15
      Margins.Left = 10
      Margins.Top = 20
      Margins.Right = 450
      Align = alTop
      Alignment = taRightJustify
      Caption = 'CPF:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      ExplicitLeft = 126
      ExplicitWidth = 27
    end
    object lblConta: TLabel
      AlignWithMargins = True
      Left = 11
      Top = 214
      Width = 142
      Height = 15
      Margins.Left = 10
      Margins.Top = 20
      Margins.Right = 450
      Align = alTop
      Alignment = taRightJustify
      Caption = 'N'#250'mero da Conta:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      ExplicitLeft = 52
      ExplicitWidth = 101
    end
    object shp_Cadastrar: TShape
      AlignWithMargins = True
      Left = 236
      Top = 268
      Width = 132
      Height = 41
      Margins.Left = 235
      Margins.Top = 10
      Margins.Right = 235
      Margins.Bottom = 25
      Align = alBottom
      Shape = stRoundRect
      ExplicitLeft = 248
      ExplicitTop = 262
      ExplicitWidth = 146
    end
    object spdBtn_Cadastrar: TSpeedButton
      Left = 226
      Top = 268
      Width = 152
      Height = 41
      Caption = 'Cadastrar'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = spdBtn_CadastrarClick
    end
    object edt_NumConta: TEdit
      Left = 160
      Top = 96
      Width = 421
      Height = 23
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object mskEdt_DtNascimento: TMaskEdit
      Left = 160
      Top = 134
      Width = 71
      Height = 23
      EditMask = '##/##/####;1;_'
      MaxLength = 10
      TabOrder = 1
      Text = '  /  /    '
    end
    object mskEdt_CPF: TMaskEdit
      Left = 160
      Top = 172
      Width = 88
      Height = 23
      EditMask = '###.###.###-##;1;_'
      MaxLength = 14
      TabOrder = 2
      Text = '   .   .   -  '
    end
    object mskEdt_NrConta: TMaskEdit
      Left = 160
      Top = 210
      Width = 49
      Height = 23
      EditMask = '####-#;1;_'
      MaxLength = 6
      TabOrder = 3
      Text = '    - '
    end
  end
end
