unit Cadastro;

interface

uses Deposito_Saque, ContaBancaria, Global,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Mask, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls;

type
  Tfrm_Cadastro = class(TForm)
    pnl: TPanel;
    edt_NumConta: TEdit;
    lbl_NomeTitular: TLabel;
    lbl_DtNascimento: TLabel;
    lbl_Info1: TLabel;
    lbl_CPF: TLabel;
    mskEdt_DtNascimento: TMaskEdit;
    mskEdt_CPF: TMaskEdit;
    lblConta: TLabel;
    mskEdt_NrConta: TMaskEdit;
    shp_Cadastrar: TShape;
    spdBtn_Cadastrar: TSpeedButton;
    procedure spdBtn_DepositarClick(Sender: TObject);
    procedure spdBtn_CadastrarClick(Sender: TObject);
    procedure spdBtn_ExibirSaldoClick(Sender: TObject);
    procedure spdBtn_SairClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Class Procedure CadastrarConta(pOwner:TComponent);
  end;

var
  frm_Cadastro: Tfrm_Cadastro;

implementation

{$R *.dfm}

{ Tfrm_Cadastro }

class procedure Tfrm_Cadastro.CadastrarConta(pOwner: TComponent);
begin
  var Lfrm_Cadastro := Tfrm_Cadastro.Create(pOwner);

  try
    if (Lfrm_Cadastro.ShowModal = mrOk) then
      Conta := TcontaBancaria.ConsContaBancaria(Lfrm_Cadastro.edt_NumConta.Text, Lfrm_Cadastro.mskEdt_CPF.Text, Lfrm_Cadastro.mskEdt_DtNascimento.Text, Lfrm_Cadastro.mskEdt_NrConta.Text);
  finally
      Lfrm_Cadastro.Free;
  end;
end;

procedure Tfrm_Cadastro.spdBtn_CadastrarClick(Sender: TObject);
begin
  if edt_NumConta.Text = '' then
     ShowMessage('Por favor, informe o nome do titular da conta.')
  else if mskEdt_CPF.text = '   .   .   -  ' then
    ShowMessage('Por favor, informe o CPF.')
  else if mskEdt_NrConta.Text = '    - ' then
    ShowMessage('Por favor, informe o número da conta.')
  else if mskEdt_DtNascimento.Text = '  /  /    ' then
    ShowMessage('Por favor, informe a data de nascimento.')
  else
  begin
    ShowMessage('Conta cadastrada com sucesso!');
    ModalResult := mrOk;
  end;

end;

procedure Tfrm_Cadastro.spdBtn_DepositarClick(Sender: TObject);
begin
  Tfrm_SaqueDeposito.Depositar(self);
  ShowMessage('Depósito realisado com sucesso!');
end;

procedure Tfrm_Cadastro.spdBtn_ExibirSaldoClick(Sender: TObject);
begin
  try
    ShowMessage('Seu saldo é de' + floattostr(Conta.Saldo));
  except
    ShowMessage('Antes de verificar o saldo crie uma conta.');
  end;
end;

procedure Tfrm_Cadastro.spdBtn_SairClick(Sender: TObject);
begin
  close;
end;

end.
