unit ContaBancaria;

interface

uses  Vcl.Dialogs;

  type
    TcontaBancaria = class
  private
      FNome: string;
      FCpf: string;
      FDtNascimento: string;
      FNrConta: string;
      FSaldo: double;

  public
      property Nome: string read FNome write FNome;
      property Cpf: string read FCpf write FCpf;
      property DtNascimento: string read FDtNascimento write FDtNascimento;
      property NrConta: string read FNrConta write FNrConta;
      property Saldo: double read FSaldo;
      procedure Saque(AValor:double);
      procedure Deposito(AValor:double);
      constructor ConsContaBancaria(ANome: string; ACpf: string; ADtNascimento: string; ANrConta: string);
  end;

implementation

{ TcontaBancaria }

constructor TcontaBancaria.ConsContaBancaria(ANome, ACpf, ADtNascimento: string;
  ANrConta: string);
begin
  FSaldo :=0;

  FNome:= ANome;
  FCpf:= ACpf;
  FDtNascimento:= DtNascimento;
  FNrConta:= ANrConta;
end;

procedure TcontaBancaria.Deposito(AValor: double);
begin
  FSaldo:=  FSaldo + AValor;
  ShowMessage('Valor depositado com sucesso!')
end;

procedure TcontaBancaria.Saque(AValor: double);
begin
  if FSaldo <= AValor then
  ShowMessage('O valor do saque é maior do que o saldo disponível. Verifique!')
  else
  begin
    FSaldo:= FSaldo - AValor;
    ShowMessage('Valor sacado com sucesso!')
  end;
end;

end.
