object FrmProdutos: TFrmProdutos
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Cadastro de Produtos'
  ClientHeight = 264
  ClientWidth = 1000
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  TextHeight = 17
  object LblCodigoBarras: TLabel
    Left = 8
    Top = 64
    Width = 87
    Height = 17
    Caption = 'C'#243'digo Barras:'
  end
  object LblProduto: TLabel
    Left = 36
    Top = 112
    Width = 50
    Height = 17
    Caption = 'Produto:'
  end
  object LblCusto: TLabel
    Left = 6
    Top = 160
    Width = 92
    Height = 17
    Caption = 'Pre'#231'o de Custo:'
  end
  object LblVenda: TLabel
    Left = 272
    Top = 64
    Width = 95
    Height = 17
    Caption = 'Pre'#231'o de Venda:'
  end
  object LblEstoque: TLabel
    Left = 317
    Top = 112
    Width = 50
    Height = 17
    Caption = 'Estoque:'
  end
  object LblUnidade: TLabel
    Left = 8
    Top = 216
    Width = 101
    Height = 17
    Caption = 'Unidade Medida:'
  end
  object EdtCodigoBarras: TEdit
    Left = 115
    Top = 61
    Width = 121
    Height = 25
    TabOrder = 0
  end
  object EdtProduto: TEdit
    Left = 115
    Top = 109
    Width = 121
    Height = 25
    TabOrder = 1
  end
  object EdtCusto: TEdit
    Left = 115
    Top = 157
    Width = 121
    Height = 25
    TabOrder = 2
  end
  object EdtVenda: TEdit
    Left = 384
    Top = 61
    Width = 121
    Height = 25
    TabOrder = 3
  end
  object EdtEstoque: TEdit
    Left = 384
    Top = 109
    Width = 121
    Height = 25
    TabOrder = 4
  end
  object MemoAviso: TMemo
    Left = 349
    Top = 159
    Width = 156
    Height = 66
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsItalic]
    Lines.Strings = (
      'Somente salve ap'#243's validar '
      'internamente todas as '
      'informa'#231#245'es preenchidas '
      'referentes ao produto.')
    ParentFont = False
    ReadOnly = True
    TabOrder = 5
  end
  object BtnSalvar: TButton
    Left = 115
    Top = 8
    Width = 89
    Height = 41
    Cursor = crHandPoint
    Caption = 'Salvar'
    TabOrder = 6
    OnClick = BtnSalvarClick
  end
  object BtnEditar: TButton
    Left = 232
    Top = 8
    Width = 89
    Height = 41
    Cursor = crHandPoint
    Caption = 'Editar'
    TabOrder = 7
    OnClick = BtnEditarClick
  end
  object BtnApagar: TButton
    Left = 349
    Top = 8
    Width = 89
    Height = 41
    Cursor = crHandPoint
    Caption = 'Apagar'
    TabOrder = 8
    OnClick = BtnApagarClick
  end
  object BtnLimpar: TButton
    Left = 6
    Top = 8
    Width = 89
    Height = 41
    Cursor = crHandPoint
    Caption = 'Limpar'
    TabOrder = 9
    OnClick = BtnLimparClick
  end
  object btnConsultarProd: TButton
    Left = 463
    Top = 6
    Width = 89
    Height = 43
    Cursor = crHandPoint
    Caption = 'Consultar'
    TabOrder = 10
    OnClick = btnConsultarProdClick
  end
  object EdtUnidade: TEdit
    Left = 115
    Top = 213
    Width = 121
    Height = 25
    TabOrder = 11
  end
  object DBGridProdutos: TDBGrid
    Left = 558
    Top = 6
    Width = 434
    Height = 250
    DataSource = DM.DsProdutos
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 12
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = [fsBold]
    Columns = <
      item
        Expanded = False
        FieldName = 'id_produto'
        Title.Caption = 'ID Produto'
        Width = 74
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'descricao'
        Title.Caption = 'Descri'#231#227'o'
        Width = 67
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'codigo_barras'
        Title.Caption = 'C'#243'digo de Barras'
        Width = 110
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'unidade'
        Title.Caption = 'UN'
        Width = 28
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
        FieldName = 'preco_custo'
        Title.Caption = 'Pre'#231'o de Custo'
        Width = 98
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'preco_venda'
        Title.Caption = 'Pre'#231'o de Venda'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'data_cadastro'
        Title.Caption = 'Data de Cadastro'
        Width = 119
        Visible = True
      end>
  end
end
