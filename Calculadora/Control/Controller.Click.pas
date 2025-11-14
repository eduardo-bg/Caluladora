unit Controller.Click;

interface

uses
  Vcl.StdCtrls,
  System.Classes;

type
  EnumOperacoes = (ADICAO, SUBTRACAO, MULTIPLICACAO, DIVISAO);


  TControllerOperacoes = class
    private
      FOperacaoAtual: EnumOperacoes;
      FCampoOperacao: TComboBox;
      procedure SetOperacaoAtual(const Value: EnumOperacoes);

    public
      procedure AddOperacao(pcampo: TComboBox);
      property OperacaoAtual: EnumOperacoes read FOperacaoAtual write SetOperacaoAtual;
      property CampoOperacao : TComboBox read FCampoOperacao write FCampoOperacao;
  end;

  TControllerEventos = class
    private
      FCampoDigitavel: String;
      FEdit : TEdit;
      FControllerOperacoes: TControllerOperacoes;

      procedure SetCampoDigitavel(const Value: String);
      procedure SetControllerOperacoes(const Value: TControllerOperacoes);

    public
      procedure onClickNumeros(Sender : TObject);
      procedure OnClickComboOperacoes(Sender: TObject);
      procedure OnClickBtIgual(Sender: TObject);

      procedure AddEdtResultado(pCampo: Tedit);
      procedure AddValorAoCampoDigitavael(pValorCaractere: String);

      procedure onKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
      procedure LimparEdtResultado(Sender : TObject);

      function CalcularExpressao(pExpressao: string): Real;

      property CampoDigitavel : String read FCampoDigitavel write SetCampoDigitavel;
      property ControllerOperacoes: TControllerOperacoes read FControllerOperacoes write SetControllerOperacoes;

      constructor Create;
      destructor Destroy; override;

  end;

implementation

uses
  Vcl.Buttons,
  System.SysUtils,
  Winapi.Windows,
  System.Types;

{ TControllerEventos }


procedure TControllerEventos.AddEdtResultado(pCampo: Tedit);
begin
  FEdit := pCampo;
end;

procedure TControllerEventos.AddValorAoCampoDigitavael(pValorCaractere: String);
begin
  FEdit.Text := pValorCaractere;
end;

function TControllerEventos.CalcularExpressao(pExpressao: string): Real;
var
  lInformacaoCampoDigitavel: TStringDynArray;
  I: Integer;
begin
  lInformacaoCampoDigitavel := pExpressao.Split([' ']);

  if Length(lInformacaoCampoDigitavel) = 0 then
    Exit(0);
  Result := StrToFloat(lInformacaoCampoDigitavel[0]);
  I := 1;
  while I < Length(lInformacaoCampoDigitavel) do
  begin
    case lInformacaoCampoDigitavel[I][1] of
      '+': Result := Result + StrToFloat(lInformacaoCampoDigitavel[I+1]);
      '-': Result := Result - StrToFloat(lInformacaoCampoDigitavel[I+1]);
      'X': Result := Result * StrToFloat(lInformacaoCampoDigitavel[I+1]);
      '/': Result := Result / StrToFloat(lInformacaoCampoDigitavel[I+1]);
    end;
    I := I + 2;
  end;
end;

constructor TControllerEventos.Create;
begin
  FControllerOperacoes := TControllerOperacoes.Create;
end;

destructor TControllerEventos.Destroy;
begin
  inherited;
  FControllerOperacoes.Free;
end;

procedure TControllerEventos.LimparEdtResultado(Sender : TObject);
begin
  FEdit.Text := EmptyStr;
  FCampoDigitavel := EmptyStr;
end;

procedure TControllerEventos.OnClickBtIgual(Sender: TObject);
begin
  FEdit.Text := (FloatToStr(CalcularExpressao(FCampoDigitavel)));
end;

procedure TControllerEventos.OnClickComboOperacoes(Sender: TObject);
begin
  FControllerOperacoes.OperacaoAtual := EnumOperacoes(TComboBox(sender).ItemIndex);
  FCampoDigitavel := FCampoDigitavel + TComboBox(sender).Text;
  AddValorAoCampoDigitavael(FCampoDigitavel);
  FControllerOperacoes.CampoOperacao.ItemIndex := -1;
end;

procedure TControllerEventos.onClickNumeros(Sender: TObject);
begin
  CampoDigitavel := CampoDigitavel + TBitBtn(sender).Caption;
  AddValorAoCampoDigitavael(CampoDigitavel);
end;

procedure TControllerEventos.onKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if char(key) in ['0'..'9'] then
  begin
    FCampoDigitavel := FCampoDigitavel + char(key);
    AddValorAoCampoDigitavael(FCampoDigitavel);
    exit;
  end;

  if key = VK_DELETE then
  begin
    LimparEdtResultado(nil);
    exit;
  end;

  case key of
    VK_ADD : begin
              FCampoDigitavel := FCampoDigitavel + ' + ';
              AddValorAoCampoDigitavael(FCampoDigitavel);
             end;

    VK_SUBTRACT : begin
                    FCampoDigitavel := FCampoDigitavel + ' - ';
                    AddValorAoCampoDigitavael(FCampoDigitavel);
                  end;

    VK_DIVIDE : begin
                  FCampoDigitavel := FCampoDigitavel + ' / ';
                  AddValorAoCampoDigitavael(FCampoDigitavel);
                end;

    VK_MULTIPLY : begin
                    FCampoDigitavel := FCampoDigitavel + ' X ';
                    AddValorAoCampoDigitavael(FCampoDigitavel);
                  end;
  end;

  if key = vk_Back then
  begin
    FEdit.SelStart := pred(Length(FEdit.Text));
    FEdit.SelLength := 1;
    FEdit.SelText := '';
    FCampoDigitavel := FEdit.Text;
  end;

  if key = VK_RETURN then
    onClickNumeros(nil);
end;

procedure TControllerEventos.SetCampoDIgitavel(const Value: String);
begin
  FCampoDigitavel := Value;
end;

procedure TControllerEventos.SetControllerOperacoes(const Value: TControllerOperacoes);
begin
  FControllerOperacoes := Value;
end;

{ TControllerOperacoes }

procedure TControllerOperacoes.AddOperacao(pcampo: TComboBox);
begin
  FCampoOperacao := pcampo;
end;

procedure TControllerOperacoes.SetOperacaoAtual(const Value: EnumOperacoes);
begin
  FOperacaoAtual := Value;
end;



end.
