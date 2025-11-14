program Projeto_Calculadora;

uses
  Vcl.Forms,
  Calculadora in 'View\Calculadora.pas' {FrmCalculadora},
  Controller.Click in 'Control\Controller.Click.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmCalculadora, FrmCalculadora);
  Application.Run;
end.
