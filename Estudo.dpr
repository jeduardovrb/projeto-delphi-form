program Estudo;

uses
  Vcl.Forms,
  Unit_Principal in 'Unit_Principal.pas' {Form_Principal},
  Unit_CadCliente in 'Unit_CadCliente.pas' {Form_CadCliente},
  Unit_Justificativa in 'Unit_Justificativa.pas' {Form_Justificativa};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm_Principal, Form_Principal);
  Application.Run;
end.
