unit Acesso;

interface

uses Deposito_Saque, Global, ContaBancaria,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons,
  Vcl.Mask;

type
  Tfrm_Login = class(TForm)
    shp_Sair: TShape;
    shp_ExibirSaldo: TShape;
    shp_Sacar: TShape;
    shp_Depositar: TShape;
    lbl_Saldo: TLabel;
    edt_NomeTitular: TEdit;
    lbl_NumConta: TLabel;
    lbl_NomeTitular: TLabel;
    lbl_Info1: TLabel;
    spdBtn_Depositar: TSpeedButton;
    spdBtn_Sair: TSpeedButton;
    spdBtn_Sacar: TSpeedButton;
    spdBtn_ExibirSaldo: TSpeedButton;
    lbl_SaldoNum: TLabel;
    edt_NumConta: TMaskEdit;
    procedure spdBtn_DepositarClick(Sender: TObject);
    procedure spdBtn_SacarClick(Sender: TObject);
    procedure spdBtn_ExibirSaldoClick(Sender: TObject);
    procedure spdBtn_SairClick(Sender: TObject);
  private
    { Private declarations }
    saldoOculto: boolean;
  public
    { Public declarations }
    Class Procedure AcessarConta(pOwner:TComponent);
  end;

var
  frm_Login: Tfrm_Login;

implementation

{$R *.dfm}

{ Tfrm_Login }

class procedure Tfrm_Login.AcessarConta(pOwner: TComponent);
begin
  var Lfrm_Login := Tfrm_Login.Create(pOwner);

  try
    if(Lfrm_Login.ShowModal = mrOk) then

  finally
    Lfrm_Login.Free;
  end;
end;

procedure Tfrm_Login.spdBtn_DepositarClick(Sender: TObject);
begin
  try
    if edt_NomeTitular.Text = '' then
   ShowMessage('Informe o nome completo do titular da conta.')
  else if edt_NumConta.Text = '' then
    ShowMessage('Informe o número da conta.')
  else if edt_NomeTitular.Text <> Conta.Nome then
    ShowMessage('Nome do titular incompatível com o cadastrado, verifique!')
  else if edt_NumConta.Text <> Conta.NrConta then
    ShowMessage('Número diferente do cadastrado, verifique!')
  else
  begin
    Tfrm_SaqueDeposito.Depositar(self);
    lbl_SaldoNum.caption := 'R$' + floattostr(Conta.Saldo);
  end;
  except
   ShowMessage('É necessário criar uma conta antes de realizar a operação.')
  end;
end;

procedure Tfrm_Login.spdBtn_ExibirSaldoClick(Sender: TObject);
begin
  try
    if edt_NomeTitular.Text = '' then
   ShowMessage('Informe o nome completo do titular da conta.')
  else if edt_NumConta.Text = '' then
    ShowMessage('Informe o número da conta.')
  else if edt_NomeTitular.Text <> Conta.Nome then
    ShowMessage('Nome do titular incompatível com o cadastrado, verifique!')
  else if edt_NumConta.Text <> Conta.NrConta then
    ShowMessage('Número diferente do cadastrado, verifique!')
  else
  begin
        if saldoOculto = false then
      begin
        lbl_SaldoNum.caption := 'R$' + floattostr(Conta.Saldo);
        saldoOculto := true;
         spdBtn_ExibirSaldo.Caption := 'Ocultar saldo';
      end
    else if saldoOculto = true then
      begin
        lbl_SaldoNum.caption := '*******';
        saldoOculto := false;
        spdBtn_ExibirSaldo.Caption := 'Exibir saldo';
      end;
  end;
  except
   ShowMessage('É necessário criar uma conta antes de realizar a operação.')
  end;
end;

procedure Tfrm_Login.spdBtn_SacarClick(Sender: TObject);
begin
    try
      if edt_NomeTitular.Text = '' then
       ShowMessage('Informe o nome completo do titular da conta.')
      else if edt_NumConta.Text = '' then
        ShowMessage('Informe o número da conta.')
      else if edt_NomeTitular.Text <> Conta.Nome then
        ShowMessage('Nome do titular incompatível com o cadastrado, verifique!')
      else if edt_NumConta.Text <> Conta.NrConta then
        ShowMessage('Número diferente do cadastrado, verifique!')
      else
      begin
        Tfrm_SaqueDeposito.Sacar(self);
        lbl_SaldoNum.caption := 'R$' + floattostr(Conta.Saldo);
      end;
    except
      ShowMessage('É necessário criar uma conta antes de realizar a operação.')
    end;
end;

procedure Tfrm_Login.spdBtn_SairClick(Sender: TObject);
begin
  close;
end;

end.
