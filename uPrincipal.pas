unit uPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons, uMovimentacoes, uProdutos, uRelatorios; // informando ao Delphi que o Form Principal irá reconhecer os forms Produtos e Movimentacoes;
type
  TFrmPrincipal = class(TForm) // criação de classe do formulário principal herdada da classe Tform
    PnlMenu: TPanel;
    caption: TPanel;
    SpdBtnProdutos: TSpeedButton;
    SpdBtnMovimentacoes: TSpeedButton;
    SpdBtnRelatorios: TSpeedButton;
    LblTitulo: TLabel;
    LblGerenciamentoEstoque: TLabel;
    LblBemVindo: TLabel;
    PnlRodaPe: TPanel;
    LblVersao: TLabel;
    procedure SpdBtnProdutosClick(Sender: TObject);
    procedure SpdBtnMovimentacoesClick(Sender: TObject);
    procedure SpdBtnRelatoriosClick(Sender: TObject);
  private
    { Private declarations } // encapsulamento
    procedure AtualizarMenu(Abotao:TSpeedButton); // procedure para atualizar o menu - espera um parâmetro do tipo speedbutton

  public
    { Public declarations }
  end;

var
  FrmPrincipal: TFrmPrincipal;   // cria variáveis para receber/armazenar as referências dos forms
  FrmMovimentacoes: TFrmMovimentacoes;

implementation

  procedure TFrmPrincipal.AtualizarMenu(Abotao: TSpeedButton);  // chamando procedure dentro da classe do form principal
  begin
    SpdBtnProdutos.Font.Color:=clSilver;
    SpdBtnMovimentacoes.Font.Color:=clSilver; // modificando propriedades de cor
    SpdBtnRelatorios.Font.Color:=clSilver;

    SpdBtnProdutos.Font.Style:=[];
    SpdBtnMovimentacoes.Font.Style:=[];
    SpdBtnRelatorios.Font.Style:=[];

    Abotao.Font.Color:=clWhite;
    Abotao.Font.Style:=[FsBold];
  end;
{$R *.dfm}

procedure TFrmPrincipal.SpdBtnMovimentacoesClick(Sender: TObject);
begin
    AtualizarMenu(SpdBtnMovimentacoes);
    Application.CreateForm(TFrmMovimentacoes, frmMovimentacoes); // cria instância form frmMovimentacoes da classe TFrmMovimentacoes
    try
      frmMovimentacoes.ShowModal; // garante a liberação da memoria zerando a referência/apontamento caso não abra o form
    finally
      FreeAndNil(frmMovimentacoes);
    end;
end;

procedure TFrmPrincipal.SpdBtnProdutosClick(Sender: TObject);
begin
     AtualizarMenu(SpdBtnProdutos);
     Application.CreateForm(TFrmProdutos, frmProdutos); // cria instância form frmProdutos da classe TFrmProdutos
     try
       frmProdutos.ShowModal;  // garante a liberação da memoria zerando a referência/apontamento caso não abra o form
     finally
       FreeAndNil(frmProdutos);
     end;
end;

procedure TFrmPrincipal.SpdBtnRelatoriosClick(Sender: TObject);
begin
    AtualizarMenu(SpdBtnRelatorios);
    Application.CreateForm(TFrmRelatorios, frmRelatorios);
    try
      frmRelatorios.ShowModal;
    finally
      FreeAndNil(frmRelatorios);
    end;
end;

end.
