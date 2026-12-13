object DM: TDM
  Height = 480
  Width = 640
  object FDConnection: TFDConnection
    Params.Strings = (
      'Database=gerenciador_estoque'
      'User_Name=postgres'
      'Password=admin'
      'Server=127.0.0.1'
      'DriverID=PG')
    Connected = True
    Left = 272
    Top = 112
  end
  object qryProdutos: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'select * from produtos;')
    Left = 96
    Top = 200
  end
  object FDPhysPgDriverLink1: TFDPhysPgDriverLink
    VendorLib = 'C:\Program Files\PostgreSQL\18\bin\x86\libpq.dll'
    Left = 272
    Top = 48
  end
  object DsProdutos: TDataSource
    DataSet = qryProdutos
    Left = 88
    Top = 288
  end
  object qryMovimentacoes: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'select * from movimentacoes')
    Left = 208
    Top = 200
  end
  object DsMovimentacoes: TDataSource
    DataSet = qryMovimentacoes
    Left = 200
    Top = 288
  end
  object qryRelatorioProdutos: TFDQuery
    Active = True
    Connection = FDConnection
    SQL.Strings = (
      
        'select id_produto, codigo_barras, descricao, unidade, quantidade' +
        ', preco_custo, preco_venda from produtos order by id_produto')
    Left = 336
    Top = 200
  end
  object DsRelatorioProduto: TDataSource
    DataSet = qryRelatorioProdutos
    Left = 336
    Top = 288
  end
  object qryRelatorioMovimentacoes: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      
        'select p.descricao, p.codigo_barras, p.quantidade AS estoque_atu' +
        'al,'
      '  m.tipo_movimentacao,'
      '  m.quantidade AS quantidade_movimentada,'
      '  m.data_movimentacao,'
      
        '  m.observacao from movimentacoes m left join produtos p ON p.id' +
        '_produto = m.id_produto order by p.descricao, m.data_movimentaca' +
        'o desc')
    Left = 496
    Top = 200
  end
  object DsRelatorioMovimentacoes: TDataSource
    DataSet = qryRelatorioMovimentacoes
    Left = 496
    Top = 288
  end
end
