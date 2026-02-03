unit dmLoft_u;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Data.Win.ADODB, Winapi.Windows,
  Winapi.Messages, System.Variants,
  Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,
  Vcl.Imaging.pngimage;

type
  TsrcLoft = class(TDataModule)
    conLoft: TADOConnection;
    tblListing: TADOTable;
    srcLoft: TDataSource;
    tblUser: TADOTable;
    tblSavedListings: TADOTable;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  srcLoft: TsrcLoft;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TsrcLoft.DataModuleCreate(Sender: TObject);
var
  Direct: string;
begin
  // Dynamically connecting to db
  Direct := getcurrentdir;
  Delete(Direct, (length(Direct) - 11), length(Direct));


  conLoft.ConnectionString := 'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=' +
    Direct + '\LoftDB.mdb;Persist Security Info=False';
  conLoft.Connected := True;

  // Active
  tblListing.active := True;
  tblUser.active := True;
  tblSavedListings.active := True;
  // Setting connection
  tblListing.Connection := conLoft;
  tblUser.Connection := conLoft;
  tblSavedListings.Connection := conLoft;
end;

end.
