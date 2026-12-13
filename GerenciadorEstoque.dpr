program GerenciadorEstoque;

uses
  Vcl.Forms,
  uPrincipal in 'uPrincipal.pas' {FrmPrincipal},
  uProdutos in 'uProdutos.pas' {FrmProdutos},
  uDM in 'uDM.pas' {DM: TDataModule},
  uMovimentacoes in 'uMovimentacoes.pas' {FrmMovimentacoes},
  uRelatorios in 'uRelatorios.pas' {FrmRelatorios};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmPrincipal, FrmPrincipal);
  Application.CreateForm(TFrmProdutos, FrmProdutos);
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TFrmMovimentacoes, FrmMovimentacoes);
  Application.CreateForm(TFrmRelatorios, FrmRelatorios);
  Application.Run;
end.
