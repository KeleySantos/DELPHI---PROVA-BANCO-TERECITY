unit login;

interface

uses  Cadastro,  Acesso,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons;

type
  Tfrm_Menu = class(TForm)
    shp_AcessarConta: TShape;
    lbl_BankName: TLabel;
    shp_CriarConta: TShape;
    spdBtn_AcessarConta: TSpeedButton;
    spdBtn_CriarConta: TSpeedButton;
    procedure spdBtn_CriarContaClick(Sender: TObject);
    procedure spdBtn_AcessarContaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frm_Menu: Tfrm_Menu;

implementation

{$R *.dfm}

procedure Tfrm_Menu.spdBtn_AcessarContaClick(Sender: TObject);
begin
   Tfrm_Login.AcessarConta(self);
end;

procedure Tfrm_Menu.spdBtn_CriarContaClick(Sender: TObject);
begin
  Tfrm_Cadastro.CadastrarConta(self);
end;

end.
