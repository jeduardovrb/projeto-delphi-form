unit Unit_Principal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, Unit_Justificativa;

type
  TForm_Principal = class(TForm)
    MainMenu1: TMainMenu;
    Cadastro1: TMenuItem;
    Departamento1: TMenuItem;
    N1: TMenuItem;
    Sair1: TMenuItem;
    pnlBotoes: TPanel;
    btnSair: TBitBtn;
    Movimentao1: TMenuItem;
    Oramento1: TMenuItem;
    N2: TMenuItem;
    Pedidos1: TMenuItem;
    Justificativa1: TMenuItem;
    procedure Sair1Click(Sender: TObject);
    procedure Departamento1Click(Sender: TObject);
    procedure Justificativa1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form_Principal: TForm_Principal;

implementation

{$R *.dfm}

uses Unit_CadCliente;

procedure TForm_Principal.Departamento1Click(Sender: TObject);
begin
  Application.CreateForm(TForm_CadCliente, Form_CadCliente);
  try
    Form_CadCliente.ShowModal;
  finally
    Form_CadCliente.Release;

    //Form_CadCliente.Free;
    //FreeAndNil(Form_CadCliente);
  end;
end;

procedure TForm_Principal.Justificativa1Click(Sender: TObject);
begin
  Application.CreateForm(TForm_Justificativa, Form_Justificativa);
  try
    Form_Justificativa.ShowModal;
  finally
    Form_Justificativa.Release;
  end;
end;

procedure TForm_Principal.Sair1Click(Sender: TObject);
begin
  Close;
end;

end.
