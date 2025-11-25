unit Deposito_Saque;

interface

uses Global,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.NumberBox;

type
  Tfrm_SaqueDeposito = class(TForm)
    lbl_Saldo: TLabel;
    lbl_SaldoNum: TLabel;
    shp_Sair: TShape;
    shp_SacarDepositar: TShape;
    shp_ExibirSaldo: TShape;
    spdBtn_DepositarSacar: TSpeedButton;
    spdBtn_Sair: TSpeedButton;
    spdBtn_ExibirSaldo: TSpeedButton;
    lbl_VlSaqueDeposito: TLabel;
    nbx_Valor: TNumberBox;
    procedure spdBtn_ExibirSaldoClick(Sender: TObject);
    procedure spdBtn_SairClick(Sender: TObject);
    procedure spdBtn_DepositarSacarClick(Sender: TObject);
  private
    { Private declarations }
    saldoOculto : boolean;
  public
    { Public declarations }
    Class Procedure Depositar(pOwner:tComponent);
    Class Procedure Sacar(pOwner:tComponent);
  end;

var
  frm_SaqueDeposito: Tfrm_SaqueDeposito;

implementation

{$R *.dfm}

{ Tfrm_SaqueDeposito }

class procedure Tfrm_SaqueDeposito.Depositar(pOwner: tComponent);
begin
  var Lfrm_SaqueDeposito := Tfrm_SaqueDeposito.create(pOwner);
  Lfrm_SaqueDeposito.spdBtn_DepositarSacar.Caption :='Depositar';

  try
    if (Lfrm_SaqueDeposito.ShowModal = mrOk) then
    Conta.Deposito(StrToFloat(Lfrm_SaqueDeposito.nbx_Valor.Text));
  finally
    Lfrm_SaqueDeposito.Free;
  end;
end;

class procedure Tfrm_SaqueDeposito.Sacar(pOwner: tComponent);
begin
  var Lfrm_SaqueDeposito := Tfrm_SaqueDeposito.create(pOwner);
  Lfrm_SaqueDeposito.spdBtn_DepositarSacar.Caption :='Sacar';
  try
    if (Lfrm_SaqueDeposito.ShowModal = mrOk) then
    Conta.Saque(StrToFloat(Lfrm_SaqueDeposito.nbx_Valor.Text));
  finally
    Lfrm_SaqueDeposito.Free;
  end;
end;

procedure Tfrm_SaqueDeposito.spdBtn_DepositarSacarClick(Sender: TObject);
begin
   ModalResult := mrOk;
end;

procedure Tfrm_SaqueDeposito.spdBtn_ExibirSaldoClick(Sender: TObject);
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

procedure Tfrm_SaqueDeposito.spdBtn_SairClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

end.
