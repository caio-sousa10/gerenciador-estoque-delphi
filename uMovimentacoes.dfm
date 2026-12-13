object FrmMovimentacoes: TFrmMovimentacoes
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Movimenta'#231#245'es de Estoque'
  ClientHeight = 264
  ClientWidth = 1000
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  OnShow = FormShow
  TextHeight = 15
  object LblProduto: TLabel
    Left = 32
    Top = 24
    Width = 47
    Height = 17
    Caption = 'Produto'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object LblQuant: TLabel
    Left = 285
    Top = 80
    Width = 68
    Height = 17
    Caption = 'Quantidade'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object SpdBtnLimpar: TSpeedButton
    Left = 260
    Top = 144
    Width = 109
    Height = 25
    Cursor = crHandPoint
    Caption = 'LIMPAR'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clGray
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    OnClick = SpdBtnLimparClick
  end
  object SpdBtnRegistrar: TSpeedButton
    Left = 260
    Top = 191
    Width = 109
    Height = 34
    Cursor = crHandPoint
    Caption = 'REGISTRAR'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clGreen
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    OnClick = SpdBtnRegistrarClick
  end
  object EdtQuant: TEdit
    Left = 260
    Top = 103
    Width = 117
    Height = 23
    TabOrder = 0
    Text = '0,00'
  end
  object GrpMovimentacoes: TGroupBox
    Left = 408
    Top = 80
    Width = 577
    Height = 176
    Caption = #218'ltimas Movimenta'#231#245'es'
    TabOrder = 1
    object DBGridMovimentacoes: TDBGrid
      Left = 3
      Top = 16
      Width = 571
      Height = 157
      DataSource = DM.DsMovimentacoes
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = [fsBold]
      Columns = <
        item
          Expanded = False
          FieldName = 'id_movimentacao'
          Title.Caption = 'ID Movimenta'#231#227'o'
          Width = 114
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'id_produto'
          Title.Caption = 'ID Produto'
          Width = 75
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'tipo_movimentacao'
          Title.Caption = 'Tipo Movimenta'#231#227'o'
          Width = 126
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'quantidade'
          Title.Caption = 'Quantidade'
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'data_movimentacao'
          Title.Caption = 'Data de Movimenta'#231#227'o'
          Width = 151
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'observacao'
          Title.Caption = 'Observa'#231#227'o'
          Width = 132
          Visible = True
        end>
    end
  end
  object RgTipoMovimentacao: TRadioGroup
    Left = 32
    Top = 80
    Width = 201
    Height = 176
    Caption = 'Tipo de Movimenta'#231#227'o'
    Items.Strings = (
      'ENTRADA'
      'SA'#205'DA')
    TabOrder = 2
  end
  object LkpProduto: TDBLookupComboBox
    Left = 32
    Top = 47
    Width = 950
    Height = 23
    KeyField = 'id_produto'
    ListField = 'descricao'
    ListSource = DM.DsProdutos
    TabOrder = 3
  end
end
