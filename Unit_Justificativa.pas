unit Unit_Justificativa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons;

type
  TForm_Justificativa = class(TForm)
    BitBtn1: TBitBtn;
    mmJustificativa: TMemo;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form_Justificativa: TForm_Justificativa;

implementation

{$R *.dfm}

procedure TForm_Justificativa.BitBtn1Click(Sender: TObject);
var
  LTamanhoString: Integer;
begin
  LTamanhoString := Length(mmJustificativa.Text);

  if LTamanhoString > 15 then
  begin
    ShowMessage('Maior que 15: ' + LTamanhoString.ToString);
    //ShowMessage('Maior que 15: ' + IntToStr(LTamanhoString);
  end
  else
  begin
    ShowMessage('Menor que 15: ' + LTamanhoString.ToString);
  end;
end;

end.
