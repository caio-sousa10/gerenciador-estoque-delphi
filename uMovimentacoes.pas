unit uMovimentacoes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Data.DB, Vcl.Grids, Vcl.DBGrids, uDM, Vcl.DBCtrls; // informando ao delphi o que ele pode ter acesso

type
  TFrmMovimentacoes = class(TForm)
    LblProduto: TLabel;
    LblQuant: TLabel;
    EdtQuant: TEdit;
    SpdBtnLimpar: TSpeedButton;
    SpdBtnRegistrar: TSpeedButton;
    GrpMovimentacoes: TGroupBox;
    RgTipoMovimentacao: TRadioGroup;
    DBGridMovimentacoes: TDBGrid;
    LkpProduto: TDBLookupComboBox;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    Procedure ConsultarProdutos;  // procedures que pertencem a esse formulário
  public
    { Public declarations }
  end;

var
  FrmMovimentacoes: TFrmMovimentacoes;

implementation

{$R *.dfm}
procedure TFrmMovimentacoes.ConsultarProdutos(); // procedure para consultar produtos
begin
      DM.qryProdutos.close;
      DM.qryProdutos.SQL.Text := 'SELECT * FROM PRODUTOS';
      DM.qryProdutos.Open(); // retornar registros pro delphi para aparecer no lookupcombobox e na grid posteriormente
end;

procedure TFrmMovimentacoes.FormShow(Sender: TObject);
begin
  ConsultarProdutos; // consulta produtos assim que abrir o form
end;

end.
