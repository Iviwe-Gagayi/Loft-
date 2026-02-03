unit MapGUI_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Winapi.WebView2, Winapi.ActiveX,
  Vcl.ExtCtrls, Vcl.Edge, Vcl.StdCtrls, Vcl.Imaging.pngimage, System.UITypes,
  strUtils;

type
  TMap = class(TForm)
    EdgeBrowser1: TEdgeBrowser;
    pnlHead: TPanel;
    imgOutline: TImage;
    imgLogo: TImage;
    pnlSearch: TPanel;
    imgSearchBar: TImage;
    imgSearch: TImage;
    btnMaps: TImage;
    edtSearch: TEdit;
    procedure EdgeBrowser1SourceChanged(Sender: TCustomEdgeBrowser;
      IsNewDocument: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure btnFocusClick(Sender: TObject);
    procedure btnMapsClick(Sender: TObject);
    procedure imgSearchMouseEnter(Sender: TObject);
    procedure imgSearchMouseLeave(Sender: TObject);
    procedure btnMapsMouseEnter(Sender: TObject);
    procedure btnMapsMouseLeave(Sender: TObject);
    procedure btnLoginMouseEnter(Sender: TObject);
    procedure btnLoginMouseLeave(Sender: TObject);
    procedure btnSignupMouseLeave(Sender: TObject);
    procedure imgSearchClick(Sender: TObject);
    procedure edtSearchClick(Sender: TObject);
  private
    { Private declarations }
    procedure setHeader;
  public
    { Public declarations }
  end;

var
  Map: TMap;
  url: string;
  formWidth: integer;

implementation

uses
  LoftGUI_u;
{$R *.dfm}

procedure TMap.btnFocusClick(Sender: TObject);
begin
  // The only thing this button does is prevent the cursor from automatically
  // selecting the edit field when the form opens which hides the text hint;
end;

procedure TMap.btnLoginMouseEnter(Sender: TObject);
begin
  pnlHead.Cursor := crHandPoint;
end;

procedure TMap.btnLoginMouseLeave(Sender: TObject);
begin
  pnlHead.Cursor := crDefault;
end;

procedure TMap.btnMapsClick(Sender: TObject);
begin
  if Length(edtSearch.Text) > 0 then
  begin
    Loft.edtSearch.OnChange(Loft.edtSearch);
  end;
  Loft.LogUserAction('Closed Map');
  Loft.LogUserAction('Went to home');
  Map.Close;
end;

procedure TMap.btnMapsMouseEnter(Sender: TObject);
begin
  pnlSearch.Cursor := crHandPoint;
end;

procedure TMap.btnMapsMouseLeave(Sender: TObject);
begin
  pnlSearch.Cursor := crDefault;
end;

procedure TMap.btnSignupMouseLeave(Sender: TObject);
begin
  pnlHead.Cursor := crDefault;
end;

procedure TMap.EdgeBrowser1SourceChanged(Sender: TCustomEdgeBrowser;
  IsNewDocument: Boolean);
var
  newUrl: string;
  posComma: integer;
  location: string;
begin
  // Removing the prefix and suffix of url to get location
  if Length(EdgeBrowser1.LocationURL) > Length('https://www.google.co.za/maps')
  then
  begin
    newUrl := EdgeBrowser1.LocationURL;
    if newUrl[Length(url) + 1] <> '@' then
    begin
      // removing prefix
      delete(newUrl, 1, Length(url));
      // Removing suffix
      posComma := pos('/', newUrl);
      location := copy(newUrl, 1, posComma - 1);
      posComma := pos(',', location);
      delete(location, posComma, Length(location));
      posComma := pos('+', location);
      if posComma > 0 then
      begin
        location[posComma] := ' ';
      end;
      edtSearch.Text := location;
    end;
  end;
end;

procedure TMap.edtSearchClick(Sender: TObject);
begin
  edtSearch.Text := 'Click on a location on the map';
end;

procedure TMap.FormCreate(Sender: TObject);
begin
  formWidth := ClientWidth;
  setHeader;
  // Navigating to google maps
  url := 'https://www.google.co.za/maps/place/';
  EdgeBrowser1.Navigate('https://www.google.co.za/maps');

end;

procedure TMap.FormResize(Sender: TObject);
begin
  // Warning message for small screens
  if ClientWidth < 846 then
  begin
    MessageDlg('Formatting Error: Device width below recommended limit (846px)',
      mtError, [mbOK], 0);
  end;
  // positoning maps button
  btnMaps.Left := imgSearch.Left - round(imgSearch.Width div 2) - 10;
  btnMaps.Width := 55;
end;

procedure TMap.imgSearchClick(Sender: TObject);
begin
  // Activating the onChange even of the edit field in the main form
  // so the search suggestion activates
  if Length(edtSearch.Text) > 0 then
  begin
    Loft.edtSearch.Text := edtSearch.Text;
    Map.Close;
  end;
end;

procedure TMap.imgSearchMouseEnter(Sender: TObject);
begin
  pnlSearch.Cursor := crHandPoint;
end;

procedure TMap.imgSearchMouseLeave(Sender: TObject);
begin
  pnlSearch.Cursor := crDefault;
end;

procedure TMap.setHeader;
begin
  // positioning elements  via code for responsive design
  // Header elements
  pnlHead.Width := formWidth;
  imgOutline.Width := formWidth;
  imgOutline.Align := alTop;
  imgOutline.picture.LoadFromFile('Images/Header/headbar.png');
  imgOutline.Stretch := True;
  imgOutline.Proportional := false;
  // Search Bar  elements
  pnlSearch.Top := pnlHead.Height + 10;
  imgSearchBar.Height := pnlSearch.Height - 40;
  imgSearchBar.Width := round(ClientWidth * 0.60);
  imgSearchBar.Left := (ClientWidth div 2) - round(ClientWidth * 0.3);
  imgSearchBar.Stretch := True;
  imgSearchBar.Proportional := false;
  edtSearch.Width := 100;
  edtSearch.Left := imgSearchBar.Left + round(imgSearchBar.Width * 0.20);
  imgSearch.Height := pnlSearch.Height - round(pnlSearch.Height * 0.60);
  imgSearch.Top := (pnlSearch.Height div 2) - imgSearch.Height + 3;
  imgSearch.Left := imgSearchBar.Left + imgSearchBar.Width -
    imgSearch.Width - 20;
end;

end.
