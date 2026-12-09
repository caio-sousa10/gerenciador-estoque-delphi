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
    Left = 256
    Top = 112
  end
  object qryProdutos: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'select * from produtos;')
    Left = 216
    Top = 192
  end
  object FDPhysPgDriverLink1: TFDPhysPgDriverLink
    VendorLib = 'C:\Program Files\PostgreSQL\18\bin\x86\libpq.dll'
    Left = 256
    Top = 56
  end
  object DsProdutos: TDataSource
    DataSet = qryProdutos
    Left = 216
    Top = 264
  end
  object qryMovimentacoes: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'select * from movimentacoes')
    Left = 304
    Top = 192
  end
  object DsMovimentacoes: TDataSource
    DataSet = qryMovimentacoes
    Left = 320
    Top = 264
  end
end
