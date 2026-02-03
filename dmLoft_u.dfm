object srcLoft: TsrcLoft
  OnCreate = DataModuleCreate
  Height = 480
  Width = 640
  object conLoft: TADOConnection
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=C:\Users\mandlagaga' +
      'yi\Desktop\2024 PAT\LoftDB.mdb;Persist Security Info=False'
    Mode = cmShareDenyNone
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 216
    Top = 152
  end
  object tblListing: TADOTable
    Connection = conLoft
    TableName = 'tblListing'
    Left = 208
    Top = 344
  end
  object srcLoft: TDataSource
    DataSet = tblListing
    Left = 324
    Top = 152
  end
  object tblUser: TADOTable
    Connection = conLoft
    TableName = 'tblUser'
    Left = 280
    Top = 360
  end
  object tblSavedListings: TADOTable
    Connection = conLoft
    TableName = 'tblSavedListings'
    Left = 360
    Top = 360
  end
end
