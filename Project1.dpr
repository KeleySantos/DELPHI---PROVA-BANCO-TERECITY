program Project1;

uses
  Vcl.Forms,
  login in 'login.pas' {frm_Menu},
  Acesso in 'Acesso.pas' {frm_Login},
  Cadastro in 'Cadastro.pas' {frm_Cadastro},
  Deposito_Saque in 'Deposito_Saque.pas' {frm_SaqueDeposito},
  ContaBancaria in 'ContaBancaria.pas',
  Global in 'Global.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(Tfrm_Menu, frm_Menu);
  Application.Run;
end.
