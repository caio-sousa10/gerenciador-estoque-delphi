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
    procedure SpdBtnLimparClick(Sender: TObject);
    procedure SpdBtnRegistrarClick(Sender: TObject);
  private
    { Private declarations }
    procedure ConsultarProdutos;  // procedures que pertencem a esse formulário
    procedure LimpaCampos;
    procedure RegistrarMovimentacao;
    procedure ConsultarMovimentacoes;
  public
    { Public declarations }
  end;

var
  FrmMovimentacoes: TFrmMovimentacoes; // referência desse formulário

implementation

{$R *.dfm}

procedure TFrmMovimentacoes.ConsultarMovimentacoes;   // procedure para consultar movimentacoes
begin
    DM.qryMovimentacoes.Close;
    DM.qryMovimentacoes.SQL.Text := 'select * from movimentacoes';
    DM.qryMovimentacoes.Open;
end;

procedure TFrmMovimentacoes.RegistrarMovimentacao();
Var
Observacao : string;  // variaveis local para armazenar informações da seleção no momento
id_prod : integer;
tp_movimentacao : integer; // criando do tipo integer para armazenar o ID da seleção para depois converter em string pro banco
tipoMov : string;
begin
    Observacao := ''; // inicializa var pra caso cliente não queira add observação
    id_prod := LkpProduto.KeyValue;
    tp_movimentacao := RgTipoMovimentacao.ItemIndex;
    if tp_movimentacao = 0 then  // atribuindo valores que a regrinha do postgres valida
    begin
        tipoMov := 'ENTRADA';
    end
    else if tp_movimentacao = 1  then
    begin
        tipoMov := 'SAIDA';
    end
    else
    begin
        ShowMessage('Selecione o tipo de movimentação...');
        exit;   // caso caia aqui, encerra procedure pra evitar o insert depois
    end;

    if MessageDlg('Deseja adicionar uma observação a essa movimentação?',mtConfirmation,[mbYes,mbNo],0)= mrYes then // função para exibir caixa dialogo para confirmar se terá observação
    begin
      InputQuery('Observação', 'Digite sua observação:', Observacao); // abre janela para que o usuário digite e armazena na variável local
    end;


    try
      if tp_Movimentacao = 0 then
      begin
        DM.qryProdutos.Close;//garante que a query esteja encerrada/fechada para alterar o comando sql na sua propriedade // evita interferir outra parte do código
        DM.qryProdutos.SQL.Text := 'Insert into movimentacoes '+'(id_produto, tipo_movimentacao,quantidade,observacao) '+ 'Values (:id_produto, :tipo_movimentacao, :quantidade, :observacao)';

        DM.qryProdutos.ParamByName('id_produto').ASInteger := id_prod;
        DM.qryProdutos.ParamByName('tipo_movimentacao').ASString := tipoMov;
        EdtQuant.Text := StringReplace(EdtQuant.Text, '.', ',', []);  // substituindo . por ,
        DM.qryProdutos.ParamByName('quantidade').AsFloat := StrToFloat(EdtQuant.Text);
        DM.qryProdutos.ParamByName('observacao').AsString := observacao;

        DM.qryProdutos.ExecSQL;
        ShowMessage('Movimentação registrada com sucesso!');

        DM.qryProdutos.Close;
        DM.qryProdutos.SQL.Text :=  'update produtos '  + 'set quantidade = quantidade + :quantidade ' + 'where id_produto=:id_produto';
        DM.qryProdutos.ParamByName('quantidade').AsFloat := StrToFloat(EdtQuant.Text);
        DM.qryProdutos.ParamByName('id_produto').ASInteger := id_prod;
        DM.qryProdutos.ExecSQL;
        ShowMessage('Quantidade atualizada!');
      end

      else
      begin
        DM.qryProdutos.Close;//garante que a query esteja encerrada/fechada para alterar o comando sql na sua propriedade // evita interferir outra parte do código
        DM.qryProdutos.SQL.Text := 'Insert into movimentacoes '+'(id_produto, tipo_movimentacao,quantidade,observacao) '+ 'Values (:id_produto, :tipo_movimentacao, :quantidade, :observacao)';

        DM.qryProdutos.ParamByName('id_produto').ASInteger := id_prod;
        DM.qryProdutos.ParamByName('tipo_movimentacao').ASString := tipoMov;
        EdtQuant.Text := StringReplace(EdtQuant.Text, '.', ',', []); // substituindo . por ,
        DM.qryProdutos.ParamByName('quantidade').AsFloat := StrToFloat(EdtQuant.Text);
        DM.qryProdutos.ParamByName('observacao').AsString := observacao;

        DM.qryProdutos.ExecSQL;

        DM.qryProdutos.Close;
        DM.qryProdutos.SQL.Text :=  'update produtos '  + 'set quantidade = quantidade - :quantidade ' + 'where id_produto=:id_produto '+ 'and quantidade>=:quantidade'; // evita registrar saida com quant estoque indisp
        DM.qryProdutos.ParamByName('quantidade').AsFloat := StrToFloat(EdtQuant.Text);
        DM.qryProdutos.ParamByName('id_produto').ASInteger := id_prod;
        DM.qryProdutos.ExecSQL;

        if DM.qryProdutos.RowsAffected = 0 then  // verificando se teve alteração no banco // caso o comando tenha evitado a gravação, estoque estava indisp
        begin
          ShowMessage('Tentativa de saída registrada, porém não permitida. Estoque indisponível. Quantidade atual mantida.');
          observacao:='Movimentação Barrada. Estoque Indisponível. Quantidade atual mantida.';
          DM.qryProdutos.SQL.Text := 'update movimentacoes '  + 'set observacao = :observacao '  +'where id_produto = :id_produto';   // alterando observação para relatório e controle
          DM.qryProdutos.ParamByName('observacao').AsString:= observacao;
          DM.qryProdutos.ParamByName('id_produto').AsInteger:= id_prod;
          DM.qryProdutos.ExecSQL;
        end
        else
        begin
         ShowMessage('Movimentação registrada. Quantidade atualizada!');
        end;
      end;

    Except on E : Exception do
       Showmessage('Ocorreu um erro ao registrar a movimentação');
    end;

end;

procedure TFrmMovimentacoes.LimpaCampos(); // procedure que retira espaços e limpa os campos preenchidos/selecionados
begin
    EdtQuant.text := Trim('');
    LkpProduto.KeyValue := Null;
    RgTipoMovimentacao.ItemIndex := -1; // atribui um índice inexistente para limpar a seleção do Rg

end;
procedure TFrmMovimentacoes.SpdBtnLimparClick(Sender: TObject);
begin
     LimpaCampos;
end;

procedure TFrmMovimentacoes.SpdBtnRegistrarClick(Sender: TObject);
begin
     if (not VarIsNull(LkpProduto.KeyValue)) and (LkpProduto.KeyValue <>0) then // antes de salvar, valida se o produto está selecionado (verifica se o valor não é nulo e o valor atribuído é diferente de 0)
     begin
       RegistrarMovimentacao;
       LimpaCampos;
       ConsultarProdutos;
       ConsultarMovimentacoes;
     end
     else
     begin
       ShowMessage('Selecione algum produto...');
     end;

end;

procedure TFrmMovimentacoes.ConsultarProdutos(); // procedure para consultar produtos
begin
      DM.qryProdutos.close;
      DM.qryProdutos.SQL.Text := 'SELECT * FROM PRODUTOS';
      DM.qryProdutos.Open(); // retornar registros pro delphi para aparecer no lookupcombobox e na grid posteriormente
end;

procedure TFrmMovimentacoes.FormShow(Sender: TObject);
begin
  ConsultarMovimentacoes; // consulta movimentacoes assim que abrir o form
  ConsultarProdutos; // consulta produtos assim que abrir o form
end;

end.
