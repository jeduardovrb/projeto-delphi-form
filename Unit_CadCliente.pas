unit Unit_CadCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.Mask;

type
  TForm_CadCliente = class(TForm)
    pnlBory: TPanel;
    pnlBotoes: TPanel;
    btnFechar: TBitBtn;
    btnConfirmar: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtCodigo: TEdit;
    edtRSocial: TEdit;
    edtCPF: TMaskEdit;
    btnClear: TBitBtn;
    procedure btnFecharClick(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form_CadCliente: TForm_CadCliente;

implementation

{$R *.dfm}

procedure TForm_CadCliente.btnFecharClick(Sender: TObject);
begin
  Close;
end;

procedure TForm_CadCliente.btnConfirmarClick(Sender: TObject);
begin
  btnConfirmar.Enabled := False;
  try
    Sleep(2000);
    if Trim(edtRSocial.Text) = '' then
    begin
      edtRSocial.SetFocus;
      ShowMessage('O Campo "Razão Social" é de preenchimento obrigatório.');
      Exit;
    end;

    //Gravar
    ShowMessage('Cadastrado com Sucesso!');
  finally
    btnConfirmar.Enabled := True;
  end;
end;

procedure TForm_CadCliente.btnClearClick(Sender: TObject);
begin
  edtCodigo.Clear;
  edtRSocial.Clear;
  edtCPF.Clear;
end;

procedure TForm_CadCliente.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SelectNext(ActiveControl, True, True);
end;

end.
