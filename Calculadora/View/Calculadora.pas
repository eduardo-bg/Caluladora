unit Calculadora;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.Buttons,
  Vcl.ExtCtrls,
  Controller.Click;

type
  TFrmCalculadora = class(TForm)
    PnPrincipal: TPanel;
    edtResultado: TEdit;
    btnNumero4: TBitBtn;
    btnNumero6: TBitBtn;
    btnNumero1: TBitBtn;
    btnNumero3: TBitBtn;
    btnVirgula: TBitBtn;
    btnNumero0: TBitBtn;
    btnIgual: TBitBtn;
    cbOperacoes: TComboBox;
    btnNumero2: TBitBtn;
    btnNumero5: TBitBtn;
    btnNumero9: TBitBtn;
    btnNumero8: TBitBtn;
    btnNumero7: TBitBtn;
    btnLimpar: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }

    FController: TControllerEventos;
  public
    { Public declarations }
  end;

var
  FrmCalculadora: TFrmCalculadora;

implementation

{$R *.dfm}


{ TFrmCalculadora }

procedure TFrmCalculadora.FormCreate(Sender: TObject);
begin

  ReportMemoryLeaksOnShutdown := True;

  FController := TControllerEventos.Create;
  FController.AddEdtResultado(edtResultado);

  btnNumero0.OnClick := FController.onClickNumeros;
  btnNumero9.OnClick := FController.onClickNumeros;
  btnNumero8.OnClick := FController.onClickNumeros;
  btnNumero7.OnClick := FController.onClickNumeros;
  btnNumero6.OnClick := FController.onClickNumeros;
  btnNumero5.OnClick := FController.onClickNumeros;
  btnNumero4.OnClick := FController.onClickNumeros;
  btnNumero3.OnClick := FController.onClickNumeros;
  btnNumero2.OnClick := FController.onClickNumeros;
  btnNumero1.OnClick := FController.onClickNumeros;
  btnVirgula.OnClick := FController.onClickNumeros;


  btnIgual.OnClick := FController.OnClickBtIgual;

  cbOperacoes.OnClick := FController.OnClickComboOperacoes;

  btnLimpar.OnClick := FController.LimparEdtResultado;
  FController.ControllerOperacoes.AddOperacao(cbOperacoes);
  FController.ControllerOperacoes.OperacaoAtual := EnumOperacoes(cbOperacoes.ItemIndex);

  Self.OnKeyDown := FController.onKeyDown;
end;


procedure TFrmCalculadora.FormDestroy(Sender: TObject);
begin
  FController.Free;
end;

procedure TFrmCalculadora.FormShow(Sender: TObject);
begin
  PnPrincipal.SetFocus
end;

end.
