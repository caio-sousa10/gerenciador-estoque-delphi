unit uRelatorios;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, frxSmartMemo, frxClass,
  frxDBSet, frCoreClasses, uDM, Vcl.ExtCtrls, Vcl.Buttons;

type
  TFrmRelatorios = class(TForm) // cria classe TFrmRelatorios herdando propriedades e metodos da TForm
    pnlCabecalho: TPanel;
    lblTitulo: TLabel;
    lblDescricaoModulo: TLabel;
    gbRelatorios: TGroupBox;
    frxReportEstoque: TfrxReport;
    frxDBProdutos: TfrxDBDataset;
    pnlRelatEstoque: TPanel;
    lblRelEstoque: TLabel;
    lblDescRelatEstoque: TLabel;
    BtnRelatEstoque: TSpeedButton;
    pnlRelatMovimentacoes: TPanel;
    lblRelMovimentacoes: TLabel;
    lblDescRelatMovimentacoes: TLabel;
    BtnRelatMovimentacoes: TSpeedButton;
    frxReportMovimentacoes: TfrxReport;
    frxDBMovimentacoes: TfrxDBDataset;
    procedure BtnRelatEstoqueClick(Sender: TObject);
    procedure BtnRelatMovimentacoesClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRelatorios: TFrmRelatorios; // Var global que poderá armazenar a referência do form atual // pode ser acessada de outra unit se estiver declarada no uses

implementation

{$R *.dfm}

procedure TFrmRelatorios.BtnRelatEstoqueClick(Sender: TObject);
begin
     DM.qryRelatorioProdutos.Close; // garante que a query esteja fechada para realizar alteracao no comando sql // evita alterar outras querys
     DM.qryRelatorioProdutos.SQL.Text := 'select * from produtos order by descricao';
     DM.qryRelatorioProdutos.Open(); // disponibiliza retorno na query para que o delphi consiga utilizar em outros objetos

     frxReportEstoque.ShowReport; // chamando o relatório em tela
end;

procedure TFrmRelatorios.BtnRelatMovimentacoesClick(Sender: TObject);
begin
    DM.qryRelatorioMovimentacoes.Close;    //comando sql inserido diretamente na qry do data module
    DM.qryRelatorioMovimentacoes.open();

    frxReportMovimentacoes.ShowReport;
end;

end.
