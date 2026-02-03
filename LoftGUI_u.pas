unit LoftGUI_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Imaging.pngimage,
  Vcl.StdCtrls, StrUtils, Vcl.Menus, System.UITypes, AdvMenus, AdvPanel, IdSMTP,
  IdMessage, IdSSLOpenSSL, IdText, IdExplicitTLSClientServerBase,
  IdAttachmentFile,
  System.Character, data.DB, IdSSL, IdException;

type
  TLoft = class(TForm)
    pnlHead: TPanel;
    btnSignup: TImage;
    btnLogin: TImage;
    imgLogo: TImage;
    imgOutline: TImage;
    pnlSearch: TPanel;
    imgSearchBar: TImage;
    edtSearch: TEdit;
    imgSearch: TImage;
    pnlFilter: TPanel;
    lbxSearch: TListBox;
    buy_rent: TImage;
    max: TImage;
    min: TImage;
    bedrooms: TImage;
    more: TImage;
    btnMaps: TImage;
    pnlMore: TPanel;
    garage: TImage;
    sqFoot: TImage;
    slideTimer: TTimer;
    slideTimer2: TTimer;
    lblUpdate: TLabel;
    Styler: TAdvMenuStyler;
    bathroom: TImage;
    maxBuyMenu: TAdvPopupMenu;
    minRentMenu: TAdvPopupMenu;
    BedroomMenu: TAdvPopupMenu;
    garageMenu: TAdvPopupMenu;
    bathroomMenu: TAdvPopupMenu;
    buyRentMenu: TAdvPopupMenu;
    Any: TMenuItem;
    one: TMenuItem;
    N21: TMenuItem;
    N31: TMenuItem;
    N41: TMenuItem;
    N51: TMenuItem;
    Any1: TMenuItem;
    N11: TMenuItem;
    N22: TMenuItem;
    N32: TMenuItem;
    N42: TMenuItem;
    N52: TMenuItem;
    Buy1: TMenuItem;
    Buy2: TMenuItem;
    Any3: TMenuItem;
    R10001: TMenuItem;
    R15001: TMenuItem;
    R20001: TMenuItem;
    R25001: TMenuItem;
    R30001: TMenuItem;
    R35001: TMenuItem;
    R40001: TMenuItem;
    R45001: TMenuItem;
    R50001: TMenuItem;
    R60001: TMenuItem;
    R70001: TMenuItem;
    R80001: TMenuItem;
    R90001: TMenuItem;
    R100001: TMenuItem;
    R150001: TMenuItem;
    R200001: TMenuItem;
    R250001: TMenuItem;
    R300001: TMenuItem;
    R350001: TMenuItem;
    R300002: TMenuItem;
    R500001: TMenuItem;
    R600001: TMenuItem;
    R700001: TMenuItem;
    R800001: TMenuItem;
    maxRentMenu: TAdvPopupMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem5: TMenuItem;
    MenuItem6: TMenuItem;
    MenuItem7: TMenuItem;
    MenuItem8: TMenuItem;
    MenuItem9: TMenuItem;
    MenuItem10: TMenuItem;
    MenuItem11: TMenuItem;
    MenuItem12: TMenuItem;
    MenuItem13: TMenuItem;
    MenuItem14: TMenuItem;
    MenuItem15: TMenuItem;
    MenuItem16: TMenuItem;
    MenuItem17: TMenuItem;
    MenuItem18: TMenuItem;
    MenuItem19: TMenuItem;
    MenuItem20: TMenuItem;
    MenuItem21: TMenuItem;
    MenuItem22: TMenuItem;
    MenuItem23: TMenuItem;
    MenuItem24: TMenuItem;
    MenuItem25: TMenuItem;
    N12: TMenuItem;
    N23: TMenuItem;
    N33: TMenuItem;
    N43: TMenuItem;
    N53: TMenuItem;
    Any4: TMenuItem;
    pools: TImage;
    PoolMenu: TAdvPopupMenu;
    Yes1: TMenuItem;
    No1: TMenuItem;
    R1000001: TMenuItem;
    R1500001: TMenuItem;
    R2000001: TMenuItem;
    R2500001: TMenuItem;
    R3000001: TMenuItem;
    R3500001: TMenuItem;
    R4000001: TMenuItem;
    R4500001: TMenuItem;
    R5000001: TMenuItem;
    R6000001: TMenuItem;
    R7000001: TMenuItem;
    R8000001: TMenuItem;
    R9000001: TMenuItem;
    R10000001: TMenuItem;
    R12500001: TMenuItem;
    R15000001: TMenuItem;
    R17500001: TMenuItem;
    R20000001: TMenuItem;
    R25000001: TMenuItem;
    R30000001: TMenuItem;
    R3500002: TMenuItem;
    R40000001: TMenuItem;
    R45000001: TMenuItem;
    R50000001: TMenuItem;
    R60000001: TMenuItem;
    R70000001: TMenuItem;
    R80000001: TMenuItem;
    R90000001: TMenuItem;
    R100000001: TMenuItem;
    R150000001: TMenuItem;
    Any2: TMenuItem;
    minBuyMenu: TAdvPopupMenu;
    MenuItem27: TMenuItem;
    MenuItem28: TMenuItem;
    MenuItem29: TMenuItem;
    MenuItem30: TMenuItem;
    MenuItem31: TMenuItem;
    MenuItem32: TMenuItem;
    MenuItem33: TMenuItem;
    MenuItem34: TMenuItem;
    MenuItem35: TMenuItem;
    MenuItem36: TMenuItem;
    MenuItem37: TMenuItem;
    MenuItem38: TMenuItem;
    MenuItem39: TMenuItem;
    MenuItem40: TMenuItem;
    MenuItem41: TMenuItem;
    MenuItem42: TMenuItem;
    MenuItem43: TMenuItem;
    MenuItem44: TMenuItem;
    MenuItem45: TMenuItem;
    MenuItem46: TMenuItem;
    MenuItem47: TMenuItem;
    MenuItem48: TMenuItem;
    MenuItem49: TMenuItem;
    MenuItem50: TMenuItem;
    MenuItem51: TMenuItem;
    MenuItem52: TMenuItem;
    MenuItem53: TMenuItem;
    MenuItem54: TMenuItem;
    MenuItem55: TMenuItem;
    MenuItem56: TMenuItem;
    MenuItem57: TMenuItem;
    edtMinFt: TEdit;
    maxPop: TAdvPopupMenu;
    MenuItem59: TMenuItem;
    MenuItem60: TMenuItem;
    MenuItem61: TMenuItem;
    MenuItem62: TMenuItem;
    MenuItem63: TMenuItem;
    MenuItem64: TMenuItem;
    MenuItem65: TMenuItem;
    MenuItem66: TMenuItem;
    MenuItem67: TMenuItem;
    MenuItem68: TMenuItem;
    MenuItem69: TMenuItem;
    MenuItem70: TMenuItem;
    MenuItem71: TMenuItem;
    MenuItem72: TMenuItem;
    minPOP: TAdvPopupMenu;
    MenuItem73: TMenuItem;
    N201: TMenuItem;
    N401: TMenuItem;
    N601: TMenuItem;
    N801: TMenuItem;
    N1001: TMenuItem;
    N1501: TMenuItem;
    N2001: TMenuItem;
    N2501: TMenuItem;
    N3001: TMenuItem;
    N3501: TMenuItem;
    N4001: TMenuItem;
    N4501: TMenuItem;
    N5001: TMenuItem;
    pnlFeet: TAdvPanel;
    minft: TLabel;
    maxft: TLabel;
    ftDone: TImage;
    edtMaxft: TEdit;
    ScrollBox1: TScrollBox;
    pnlLogin: TAdvPanel;
    edtEmail: TEdit;
    edtPassword: TEdit;
    imgLogin: TImage;
    imgLoginBack: TImage;
    imgPassword: TImage;
    imgUser: TImage;
    lblSignup: TLabel;
    imgLoginLogo: TImage;
    pnlSignup: TAdvPanel;
    imgSignup: TImage;
    Image2: TImage;
    Image3: TImage;
    Image4: TImage;
    imgEmail2: TImage;
    imgLock1: TImage;
    imgLock2: TImage;
    lblPassword: TLabel;
    imgSignupBack: TImage;
    Image5: TImage;
    edtConfirmPass: TEdit;
    edtName: TEdit;
    edtPhone: TEdit;
    edtSetEmail: TEdit;
    edtSetPass: TEdit;
    Surname: TEdit;
    pnlGreet: TAdvPanel;
    imgGreet: TImage;
    lblGreet: TLabel;
    GreetTimer: TTimer;
    delayTimer: TTimer;
    imgProfile: TImage;
    imgBookmark: TImage;
    imgHome: TImage;
    imgBanner: TImage;
    imgHelp: TImage;
    sort: TImage;
    sortMenu: TAdvPopupMenu;
    Default1: TMenuItem;
    Pricelowesttoheighest1: TMenuItem;
    Pricehighesttolowest1: TMenuItem;
    Sizesmallestolargest1: TMenuItem;
    Sizelargesttosmallest1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure btnLoginMouseEnter(Sender: TObject);
    procedure btnLoginMouseLeave(Sender: TObject);
    procedure btnSignupMouseLeave(Sender: TObject);
    procedure btnSignupMouseEnter(Sender: TObject);
    procedure btnLoginFormClick(Sender: TObject);
    procedure imgSearchMouseEnter(Sender: TObject);
    procedure imgSearchMouseLeave(Sender: TObject);
    procedure edtSearchChange(Sender: TObject);
    procedure lbxSearchMouseEnter(Sender: TObject);
    procedure lbxSearchMouseLeave(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure buy_rentMouseEnter(Sender: TObject);
    procedure maxMouseEnter(Sender: TObject);
    procedure minMouseEnter(Sender: TObject);
    procedure bedroomsMouseEnter(Sender: TObject);
    procedure imgSignupMouseLeave(Sender: TObject);
    procedure moreMouseEnter(Sender: TObject);
    procedure moreMouseLeave(Sender: TObject);
    procedure bedroomsMouseLeave(Sender: TObject);
    procedure buy_rentMouseLeave(Sender: TObject);
    procedure maxMouseLeave(Sender: TObject);
    procedure minMouseLeave(Sender: TObject);
    procedure btnMapsClick(Sender: TObject);
    procedure btnMapsMouseEnter(Sender: TObject);
    procedure btnMapsMouseLeave(Sender: TObject);
    procedure imgSearchClick(Sender: TObject);
    procedure moreClick(Sender: TObject);
    procedure slideTimerTimer(Sender: TObject);
    procedure slideTimer2Timer(Sender: TObject);
    procedure garageMouseEnter(Sender: TObject);
    procedure garageMouseLeave(Sender: TObject);
    procedure imgSignupMouseEnter(Sender: TObject);
    procedure sqFootMouseEnter(Sender: TObject);
    procedure sqFootMouseLeave(Sender: TObject);
    procedure bedroomsClick(Sender: TObject);
    procedure buy_rentClick(Sender: TObject);
    procedure bathroomClick(Sender: TObject);
    procedure garageClick(Sender: TObject);
    procedure minClick(Sender: TObject);
    procedure maxClick(Sender: TObject);
    procedure Buy1Click(Sender: TObject);
    procedure Buy2Click(Sender: TObject);
    procedure lbxSearchClick(Sender: TObject);
    procedure poolsClick(Sender: TObject);
    procedure bathroomMouseEnter(Sender: TObject);
    procedure bathroomMouseLeave(Sender: TObject);
    procedure poolsMouseEnter(Sender: TObject);
    procedure poolsMouseLeave(Sender: TObject);
    procedure Yes1Click(Sender: TObject);
    procedure No1Click(Sender: TObject);
    procedure BedroomMenuClose(Sender: TObject);
    procedure BedroomMenuPopup(Sender: TObject);
    procedure BedroomMenuChange(Sender: TObject; Source: TMenuItem;
      Rebuild: Boolean);
    procedure Any1Click(Sender: TObject);
    procedure sqFootClick(Sender: TObject);
    procedure FormClick(Sender: TObject);
    procedure pnlMoreClick(Sender: TObject);
    procedure pnlFilterClick(Sender: TObject);
    procedure pnlSearchClick(Sender: TObject);
    procedure pnlHeadClick(Sender: TObject);
    procedure edtMaxftClick(Sender: TObject);
    procedure edtMinFtClick(Sender: TObject);
    procedure ftDoneMouseEnter(Sender: TObject);
    procedure imgHelpClick(Sender: TObject);
    procedure ftDoneMouseLeave(Sender: TObject);
    procedure ftDoneClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure imgLoginBackClick(Sender: TObject);
    procedure imgLoginBackMouseEnter(Sender: TObject);
    procedure imgLoginBackMouseLeave(Sender: TObject);
    procedure lblSignupClick(Sender: TObject);
    procedure btnLoginClick(Sender: TObject);
    procedure lblSignupMouseEnter(Sender: TObject);
    procedure lblSignupMouseLeave(Sender: TObject);
    procedure imgLoginClick(Sender: TObject);
    procedure btnSignupClick(Sender: TObject);
    procedure imgSignupBackClick(Sender: TObject);
    procedure imgSignupBackMouseEnter(Sender: TObject);
    procedure imgSignupBackMouseLeave(Sender: TObject);
    procedure imgSignupClick(Sender: TObject);
    procedure SurnameKeyPress(Sender: TObject; var Key: Char);
    procedure edtNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtPhoneKeyPress(Sender: TObject; var Key: Char);
    procedure edtPasswordKeyPress(Sender: TObject; var Key: Char);
    procedure edtEmailKeyPress(Sender: TObject; var Key: Char);
    procedure GreetTimerTimer(Sender: TObject);
    procedure delayTimerTimer(Sender: TObject);
    procedure imgProfileMouseEnter(Sender: TObject);
    procedure imgBookmarkMouseEnter(Sender: TObject);
    procedure imgHomeMouseEnter(Sender: TObject);
    procedure imgProfileMouseLeave(Sender: TObject);
    procedure imgBookmarkMouseLeave(Sender: TObject);
    procedure imgHomeMouseLeave(Sender: TObject);
    procedure imgBookmarkClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure imgProfileClick(Sender: TObject);
    procedure sortClick(Sender: TObject);
    procedure Default1Click(Sender: TObject);
    procedure Pricelowesttoheighest1Click(Sender: TObject);
    procedure Pricehighesttolowest1Click(Sender: TObject);
    procedure Sizesmallestolargest1Click(Sender: TObject);
    procedure Sizelargesttosmallest1Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
    procedure setHeader;
    procedure resetfilter;
    procedure search(address: string; buy: Boolean; max: Integer; min: Integer;
      bathroom: Integer; bedrooms: Integer; garage: Integer;
      minsqFoot, maxsqFoot: Integer; pool: Boolean);
    procedure assignMenuItem;
    /// //////////////////////////
    /// Filter Items     ////////
    /// //////////////////////////
    procedure bedroomItem(Sender: TObject);
    procedure bathroomItem(Sender: TObject);
    procedure garageItem(Sender: TObject);
    procedure poolItem(Sender: TObject);
    procedure minPriceItem(Sender: TObject);
    procedure maxPriceItem(Sender: TObject);
    procedure minSqItem(Sender: TObject);
    procedure maxsqItem(Sender: TObject);
    //
    procedure bookMark(Sender: TObject);
    //
    function validatePass(password: string): Boolean;
    function verifyEmail(email: string): Boolean;
    // Greeting message and icons
    procedure greet;
    //
    procedure hover(Sender: TObject);
    procedure hoverleave(Sender: TObject);
    //
    procedure openDetails(Sender: TObject);
    // Logging
    procedure writeToTextfile(Filename, text: string);
    procedure LogUserAction(Action: string);
  end;

var
  Loft: TLoft;
  formHeight, formWidth: Integer;
  UID: STRING;
  buy: Boolean;
  pool: Boolean;
  maxPrice: Integer;
  minPrice: Integer;
  numbedroom: Integer;
  numbathroom: Integer;
  numgarage: Integer;
  minsqFoot: Integer;
  maxsqFoot: Integer;
  sortby: string;
  slided: Boolean;
  SlideSpeed: Integer;
  filterClicked: Boolean;
  //
  bLoggedin: Boolean;
  sUID: string;
  // array of disposable email domains
  Domains: array [1 .. 44] of string;
  // LID used for the details page
  DetailLID: string;

implementation

uses
  LoginGUI_u, MapGUI_u, dmLoft_u, Saved_ListingGUI_u, DetailsGUI_u,
  ProfileGUI_u, HelpGUI_u;
{$R *.dfm}

procedure TLoft.Any1Click(Sender: TObject);
begin
  filterClicked := false;
end;

procedure TLoft.assignMenuItem;
var
  i: Integer;
  // This procedure assigns every menu items onclick event
  // to that of a reset button which sets the variable: filterclicked to
  // false
begin
  // Bathroom
  for i := 0 to bathroomMenu.Items.Count - 1 do
  begin
    bathroomMenu.Items[i].OnClick := bathroomItem;
  end;
  // // Bedroom
  for i := 0 to BedroomMenu.Items.Count - 1 do
  begin
    BedroomMenu.Items[i].OnClick := bedroomItem;
  end;
  // // Pool
  for i := 0 to PoolMenu.Items.Count - 1 do
  begin
    PoolMenu.Items[i].OnClick := poolItem;
  end;
  // // garage
  for i := 0 to garageMenu.Items.Count - 1 do
  begin
    garageMenu.Items[i].OnClick := garageItem;
  end;
  // // min rent menu
  for i := 0 to minRentMenu.Items.Count - 1 do
  begin
    minRentMenu.Items[i].OnClick := minPriceItem;
  end;
  // // // min buy menu
  for i := 0 to minBuyMenu.Items.Count - 1 do
  begin
    minBuyMenu.Items[i].OnClick := minPriceItem;
  end;
  // // // max buy menu
  for i := 0 to maxBuyMenu.Items.Count - 1 do
  begin
    maxBuyMenu.Items[i].OnClick := maxPriceItem;
  end;
  // // max rent
  for i := 0 to maxRentMenu.Items.Count - 1 do
  begin
    maxRentMenu.Items[i].OnClick := maxPriceItem;
  end;
  // min sqFoot
  for i := 0 to minPOP.Items.Count - 1 do
  begin
    minPOP.Items[i].OnClick := minSqItem;
  end;
  // max sqFoot
  for i := 0 to maxPop.Items.Count - 1 do
  begin
    maxPop.Items[i].OnClick := maxsqItem;
  end;

end;

procedure TLoft.bathroomClick(Sender: TObject);
begin
  if filterClicked = false then
  begin
    bathroomMenu.Popup((bathroom.Left + round(bathroom.Width * 0.5)),
      round(pnlMore.Top + bathroom.Height * 1.5));
    filterClicked := true;
  end
  else if filterClicked = true then
  begin
    bathroomMenu.CloseMenu;
    filterClicked := false;
  end;

end;

procedure TLoft.bathroomItem(Sender: TObject);
var
  holder: string;
begin
  // This procedure stores the value selected from the bathroom popup menu
  // in the numbathroom  variable for later use
  if (Sender as TMenuItem).Caption = '&Any' then
  begin
    numbathroom := -1;
  end
  else
  begin
    holder := (Sender as TMenuItem).Caption;
    numbathroom := StrToInt(holder[2]);
  end;
  resetfilter;
end;

procedure TLoft.bathroomMouseEnter(Sender: TObject);
begin
  pnlMore.Cursor := crHandPoint;
  pnlFilter.Cursor := crHandPoint;
end;

procedure TLoft.bathroomMouseLeave(Sender: TObject);
begin
  pnlMore.Cursor := crDefault;
  pnlFilter.Cursor := crDefault;
end;

procedure TLoft.bedroomItem(Sender: TObject);
var
  holder: string;
begin
  // This procedure stores the value selected from the bedroom popup menu
  // in the numBedroom  variable for later use
  if (Sender as TMenuItem).Caption = '&Any' then
  begin
    numbedroom := -1;
  end
  else
  begin
    holder := (Sender as TMenuItem).Caption;
    numbedroom := StrToInt(holder[2]);
  end;
  resetfilter;
end;

procedure TLoft.BedroomMenuChange(Sender: TObject; Source: TMenuItem;
  Rebuild: Boolean);
begin
  filterClicked := false;
end;

procedure TLoft.BedroomMenuClose(Sender: TObject);
begin
  filterClicked := false;

end;

procedure TLoft.BedroomMenuPopup(Sender: TObject);
begin
  filterClicked := false;
end;

procedure TLoft.bedroomsClick(Sender: TObject);
begin
  // handles closing and opening of popup menus
  if filterClicked = false then
  begin
    BedroomMenu.Popup((bedrooms.Left + round(bedrooms.Width * 0.5)),
      round(pnlFilter.Top + bedrooms.Height * 1.5));
    filterClicked := true;
  end
  else if filterClicked = true then
  begin
    BedroomMenu.CloseMenu;
    filterClicked := false;
  end;
end;

procedure TLoft.bedroomsMouseEnter(Sender: TObject);
begin
  pnlFilter.Cursor := crHandPoint;
end;

procedure TLoft.bedroomsMouseLeave(Sender: TObject);
begin
  pnlFilter.Cursor := crDefault;
end;

procedure TLoft.bookMark(Sender: TObject);
var
  LID, NewSLID: string;
  SLIDNum: Integer;
  alreadyAdded: Boolean;
  i: Integer;
begin
  alreadyAdded := false;
  // Changing the colour of the bookmark if
  // the user is logged in
  if bLoggedin = true then
  begin
    srcLoft.tblSavedListings.First;
    for i := 1 to srcLoft.tblSavedListings.RecordCount do
    begin
      if (srcLoft.tblSavedListings['LID'] = (Sender as TImage).Parent.Name) and
        (srcLoft.tblSavedListings['UID'] = UID) then
      begin
        alreadyAdded := true;
      end;
      srcLoft.tblSavedListings.Next;
    end;

    if alreadyAdded = false then
    begin
      (Sender as TImage).Picture.LoadFromFile
        ('Images\Property Icons\yesBookmark.png');
      // Adding property to saved Listings
      LID := (Sender as TImage).Parent.Name;

      // Find the maximum existing SLID
      srcLoft.tblSavedListings.Last;
      // Using beggining of file (BOF) incase the table is empty
      if not srcLoft.tblSavedListings.BOF then
      begin
        NewSLID := srcLoft.tblSavedListings['SLID'];
        SLIDNum := StrToInt(Copy(NewSLID, 3, Length(NewSLID)));
        SLIDNum := SLIDNum + 1;
        NewSLID := 'SL' + IntToStr(SLIDNum);
      end
      else
      begin
        NewSLID := 'SL1';
      end;

      // Add property to saved listings
      srcLoft.tblSavedListings.Append;
      srcLoft.tblSavedListings['UID'] := UID;
      srcLoft.tblSavedListings['LID'] := LID;
      srcLoft.tblSavedListings['SLID'] := NewSLID;
      srcLoft.tblSavedListings.Post;
      //
      ShowMessage('Added to saved listings');
      // logging
      if bLoggedin = true then
      begin
        LogUserAction('Saved listing: ' + LID);
      end;
    end
    else if alreadyAdded = true then
    begin
      (Sender as TImage).Picture.LoadFromFile
        ('Images\Property Icons\notBookmark.png');
      // Remove property from saved listings
      srcLoft.tblSavedListings.First;
      for i := 1 to srcLoft.tblSavedListings.RecordCount do
      begin
        srcLoft.tblSavedListings.Edit;
        if (srcLoft.tblSavedListings['LID'] = (Sender as TImage).Parent.Name)
          and (srcLoft.tblSavedListings['UID'] = UID) then
        begin
          srcLoft.tblSavedListings.Edit;
          srcLoft.tblSavedListings.Delete;
          srcLoft.tblSavedListings.Post;
        end;
        srcLoft.tblSavedListings.Next;
      end;
      //
      ShowMessage('Removed from saved listings');
      // logging
      if bLoggedin = true then
      begin
        LogUserAction('Unsaved listing: ' + LID);
      end;
    end;
  end
  else
  begin
    // Show Login Panel
    pnlLogin.Visible := true;
    pnlLogin.Top := (ClientHeight - pnlLogin.Height) div 2;
    pnlLogin.Left := (ClientWidth - pnlLogin.Width) div 2;
    // disable all other panels to force user to close panel before continuing
    pnlFilter.Enabled := false;
    ScrollBox1.Enabled := false;
    pnlSearch.Enabled := false;
  end;
end;

procedure TLoft.btnLoginClick(Sender: TObject);
begin
  pnlLogin.Visible := true;
  pnlSignup.Visible := false;
  pnlLogin.Top := (ClientHeight - pnlLogin.Height) div 2;
  pnlLogin.Left := (ClientWidth - pnlLogin.Width) div 2;

  //
  // disable all other panels to force user to close panel before continuing
  pnlFilter.Enabled := false;
  ScrollBox1.Enabled := false;
  pnlSearch.Enabled := false;
end;

procedure TLoft.btnLoginFormClick(Sender: TObject);
begin
  Login.ShowModal;
end;

procedure TLoft.btnLoginMouseEnter(Sender: TObject);
begin
  pnlLogin.Cursor := crHandPoint;
end;

procedure TLoft.btnLoginMouseLeave(Sender: TObject);
begin
  pnlHead.Cursor := crDefault;
end;

procedure TLoft.btnMapsClick(Sender: TObject);
begin
  Map.ShowModal;
end;

procedure TLoft.btnMapsMouseEnter(Sender: TObject);
begin
  pnlSearch.Cursor := crHandPoint;
end;

procedure TLoft.btnMapsMouseLeave(Sender: TObject);
begin
  pnlSearch.Cursor := crDefault;
end;

procedure TLoft.btnSignupClick(Sender: TObject);
begin
  pnlSignup.Visible := true;
  pnlLogin.Visible := false;
  pnlSignup.Top := (ClientHeight - pnlSignup.Height) div 2;
  pnlSignup.Left := (ClientWidth - pnlSignup.Width) div 2;
  // disable all other panels to force user to close panel before continuing
  pnlFilter.Enabled := false;
  ScrollBox1.Enabled := false;
  pnlSearch.Enabled := false;
end;

procedure TLoft.btnSignupMouseEnter(Sender: TObject);
begin
  pnlHead.Cursor := crHandPoint;
end;

procedure TLoft.btnSignupMouseLeave(Sender: TObject);
begin
  pnlHead.Cursor := crDefault;
end;

procedure TLoft.Button1Click(Sender: TObject);
begin
  ShowMessage(IntToStr(minsqFoot));
end;

procedure TLoft.Buy1Click(Sender: TObject);
begin
  buy := true;

  filterClicked := false;
end;

procedure TLoft.Buy2Click(Sender: TObject);
begin
  buy := false;
  filterClicked := false;
end;

procedure TLoft.buy_rentClick(Sender: TObject);
begin
  // Handles the opening and posiiton of this button's popup
  if filterClicked = false then
  begin
    buyRentMenu.Popup((buy_rent.Left + round(buy_rent.Width * 0.5)),
      round(pnlFilter.Top + buy_rent.Height * 1.5));
    filterClicked := true;
  end
  else if filterClicked = true then
  begin
    buyRentMenu.CloseMenu;
    filterClicked := false;
  end;

end;

procedure TLoft.buy_rentMouseEnter(Sender: TObject);
begin
  pnlFilter.Cursor := crHandPoint;
end;

procedure TLoft.buy_rentMouseLeave(Sender: TObject);
begin
  pnlFilter.Cursor := crDefault;
end;

procedure TLoft.Default1Click(Sender: TObject);
begin
  sortby := 'Default';
end;

procedure TLoft.delayTimerTimer(Sender: TObject);
begin
  GreetTimer.Enabled := true;
  delayTimer.Enabled := false;
end;

procedure TLoft.edtEmailKeyPress(Sender: TObject; var Key: Char);
var
  i: Integer;
  exists: Boolean;
begin
  exists := false;
  // Enter kesy
  if Key = #13 then
  begin
    srcLoft.tblUser.First;

    if Length(edtEmail.text) = 0 then
    begin
      ShowMessage('Please Enter Email');
    end
    else if Length(edtPassword.text) = 0 then
    begin
      ShowMessage('Please Enter Password');
    end
    else if (Length(edtPassword.text) > 0) and (Length(edtEmail.text) > 0) then
    begin
      for i := 1 to srcLoft.tblUser.RecordCount do
      begin
        if (edtEmail.text = srcLoft.tblUser['Email']) and
          (edtPassword.text = srcLoft.tblUser['Password']) then
        begin
          bLoggedin := true;
          // re-enabling all other panels
          pnlFilter.Enabled := true;
          ScrollBox1.Enabled := true;
          pnlSearch.Enabled := true;
          pnlLogin.Visible := false;
          // Show Welcome Message and change icons
          pnlGreet.Visible := true;
          pnlSignup.Visible := false;
          pnlLogin.Visible := false;
          pnlGreet.Top := (ClientHeight - pnlGreet.Height) div 2;
          pnlGreet.Left := (ClientWidth - pnlGreet.Width) div 2;
          // showing welcome message on pnlGreet and changing icons
          greet;
          // Storing UID for later use
          UID := srcLoft.tblUser['UID'];
        end;
        srcLoft.tblUser.Next;
      end;
      if bLoggedin = false then
      begin
        srcLoft.tblListing.First;
        for i := 1 to srcLoft.tblUser.RecordCount do
        begin
          if (Lowercase(edtEmail.text) = Lowercase(srcLoft.tblUser['Email']))
          then
          begin
            ShowMessage('Incorrect Password');
            exists := true;
          end
          else if (i = srcLoft.tblUser.RecordCount) and (exists = false) then
          begin
            ShowMessage('Account not found');
          end;
          srcLoft.tblListing.Next
        end;
      end;
    end;
  end;

end;

procedure TLoft.edtMaxftClick(Sender: TObject);
begin
  maxPop.Popup((pnlFeet.Left + round(pnlFeet.Width * 0.5)),
    pnlFeet.Top + pnlFeet.Width);
end;

procedure TLoft.edtMinFtClick(Sender: TObject);
begin
  minPOP.Popup((pnlFeet.Left), pnlFeet.Top + pnlFeet.Width);
end;

procedure TLoft.edtNameKeyPress(Sender: TObject; var Key: Char);
begin
  // Check if the key pressed is not a letter
  if not(Key in ['a' .. 'z', 'A' .. 'Z', #8, #32]) then
  begin
    // If it's not a letter, discard the key press
    Key := #0;
  end;
end;

procedure TLoft.edtPasswordKeyPress(Sender: TObject; var Key: Char);
var
  i: Integer;
  exists: Boolean;
begin
  exists := false;
  // Enter key
  if Key = #13 then
  begin
    srcLoft.tblUser.First;

    if Length(edtEmail.text) = 0 then
    begin
      ShowMessage('Please Enter Email');
    end
    else if Length(edtPassword.text) = 0 then
    begin
      ShowMessage('Please Enter Password');
    end
    else if (Length(edtPassword.text) > 0) and (Length(edtEmail.text) > 0) then
    begin
      for i := 1 to srcLoft.tblUser.RecordCount do
      begin
        if (edtEmail.text = srcLoft.tblUser['Email']) and
          (edtPassword.text = srcLoft.tblUser['Password']) then
        begin
          bLoggedin := true;
          // re-enabling all other panels
          pnlFilter.Enabled := true;
          ScrollBox1.Enabled := true;
          pnlSearch.Enabled := true;
          pnlLogin.Visible := false;
          // Show Welcome Message and change icons
          pnlGreet.Visible := true;
          pnlSignup.Visible := false;
          pnlLogin.Visible := false;
          pnlGreet.Top := (ClientHeight - pnlGreet.Height) div 2;
          pnlGreet.Left := (ClientWidth - pnlGreet.Width) div 2;
          // showing welcome message on pnlGreet and changing icons
          greet;
          // Storing UID for later use
          UID := srcLoft.tblUser['UID'];
        end;
        srcLoft.tblUser.Next;
      end;
      if bLoggedin = false then
      begin
        srcLoft.tblListing.First;
        for i := 1 to srcLoft.tblUser.RecordCount do
        begin
          if (Lowercase(edtEmail.text) = Lowercase(srcLoft.tblUser['Email']))
          then
          begin
            ShowMessage('Incorrect Password');
            exists := true;
          end
          else if (i = srcLoft.tblUser.RecordCount) and (exists = false) then
          begin
            ShowMessage('Account not found');
          end;
          srcLoft.tblListing.Next
        end;
      end;
    end;
  end;
end;

procedure TLoft.edtPhoneKeyPress(Sender: TObject; var Key: Char);
begin
  // Allow only numbers and backspace (#8 is ASCII backspace)
  if not(Key in ['0' .. '9', #8]) then
  begin
    Key := #0; // Ignore non-numeric key presses
  end;
end;

procedure TLoft.edtSearchChange(Sender: TObject);
var
  i: Integer;
  word: string;
  suggestions: TStringList;
  suggestion: string;

begin
  lbxSearch.Clear;
  word := edtSearch.text;

  // Hiding listbox if deleted all text
  if Length(edtSearch.text) = 0 then
  begin
    lbxSearch.Visible := false;
    exit;
  end;

  // Using TStringList to store unique suggestions so you dont get 100 results for the same location
  suggestions := TStringList.Create;
  try
    srcLoft.tblListing.First;
    for i := 1 to srcLoft.tblListing.RecordCount do
    begin

      suggestion := srcLoft.tblListing['Province'] + ',' + srcLoft.tblListing
        ['City'] + ',' + srcLoft.tblListing['Surburb'];

      // Check if the suggestion already exists in the list
      if (AnsiContainsStr(UpperCase(srcLoft.tblListing['Province']),
        UpperCase(word))) or
        (AnsiContainsStr(UpperCase(srcLoft.tblListing['City']), UpperCase(word))
        ) or (AnsiContainsStr(UpperCase(srcLoft.tblListing['Surburb']),
        UpperCase(word))) then
      begin
        if not suggestions.Contains(suggestion) then
        begin
          suggestions.Add(suggestion);
          lbxSearch.Items.Add(suggestion);
        end;
      end;
      srcLoft.tblListing.Next;

    end;
    // //no result message if no matches
    if suggestions.Count = 0 then
    begin
      lbxSearch.Items.Add('Sorry. Location not found.');
    end;
    // Freeing the suggestion list to stop any memory issues or unexpected crashing
  finally
    suggestions.Free;
  end;

  lbxSearch.Visible := true;
end;

procedure TLoft.FormClick(Sender: TObject);
begin
  resetfilter;
end;

procedure TLoft.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if bLoggedin = true then
  begin
    LogUserAction('Closed Program');
  end;
end;

procedure TLoft.FormCreate(Sender: TObject);
begin
  // Warning message for small screens
  if ClientWidth < 846 then
  begin
    MessageDlg('Formatting Error: Device width below recommended limit (846px)',
      mtError, [mbOK], 0);
  end;
  formHeight := ClientHeight;
  formWidth := ClientWidth;
  setHeader;
  // initialising filter variables
  buy := true;
  pool := false;
  maxPrice := -1;
  minPrice := -1;
  numbedroom := -1;
  numbathroom := -1;
  numgarage := -1;
  minsqFoot := -1;
  maxsqFoot := -1;
  // variable for more filter options
  slided := false;
  pnlFeet.Visible := false;
  // making all menu's reset button when an option is selected
  assignMenuItem;
  //
  bLoggedin := false;
  //
  // formatting the signup form's password requirments
  lblPassword.Caption :=
    '                 8 characters minimim. 1 Uppercase, 1 Lowercase,' + #13 +
    '                                1 special character required';
  // Array of disposable emails:
  Domains[1] := '10minutemail.com';
  Domains[2] := '30minutemail.com';
  Domains[3] := '33mail.com';
  Domains[4] := '4mail.cf';
  Domains[5] := '60minutemail.com';
  Domains[6] := 'abcmail.email';
  Domains[7] := 'airmailbox.website';
  Domains[8] := 'amail.club';
  Domains[9] := 'binkmail.com';
  Domains[10] := 'bio-muesli.net';
  Domains[11] := 'bouncr.com';
  Domains[12] := 'burner-email.com';
  Domains[13] := 'burnermail.io';
  Domains[14] := 'courriel.fr.nf';
  Domains[15] := 'discard.email';
  Domains[16] := 'discardmail.com';
  Domains[17] := 'discardmail.de';
  Domains[18] := 'dispostable.com';
  Domains[19] := 'dropmail.me';
  Domains[20] := 'emailondeck.com';
  Domains[21] := 'emailll.org';
  Domains[22] := 'emailtemporal.org';
  Domains[23] := 'fakeinbox.com';
  Domains[24] := 'fakedemail.com';
  Domains[25] := 'fakesmail.com';
  Domains[26] := 'gishpuppy.com';
  Domains[27] := 'guerillamail.com';
  Domains[28] := 'hottempmail.com';
  Domains[29] := 'inboxbear.com';
  Domains[30] := 'inboxkitten.com';
  Domains[31] := 'instaddr.com';
  Domains[32] := 'mail-temp.com';
  Domains[33] := 'mail.tm';
  Domains[34] := 'mailcatch.com';
  Domains[35] := 'mailexpire.com';
  Domains[36] := 'mailinator.com';
  Domains[37] := 'mailnesia.com';
  Domains[38] := 'mailnull.com';
  Domains[39] := 'mailtemp.net';
  Domains[40] := 'mailtothis.com';
  Domains[41] := 'mintemail.com';
  Domains[42] := 'my10minutemail.com';
  Domains[43] := 'mytrashmail.com';
  Domains[44] := 'nospam.today';
  //
  pnlGreet.DoubleBuffered := true;
end;

procedure TLoft.FormResize(Sender: TObject);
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

procedure TLoft.ftDoneClick(Sender: TObject);
begin
  filterClicked := false;
  pnlFeet.Visible := false;
end;

procedure TLoft.ftDoneMouseEnter(Sender: TObject);
begin
  pnlFeet.Cursor := crHandPoint;
end;

procedure TLoft.ftDoneMouseLeave(Sender: TObject);
begin
  pnlFeet.Cursor := crDefault;
end;

procedure TLoft.garageClick(Sender: TObject);
begin
  if filterClicked = false then
  begin
    garageMenu.Popup((garage.Left + round(garage.Width * 0.5)),
      round(pnlMore.Top + garage.Height * 1.5));
    filterClicked := true;
  end
  else if filterClicked = true then
  begin
    garageMenu.CloseMenu;
    filterClicked := false;
  end;
end;

procedure TLoft.garageItem(Sender: TObject);
var
  holder: string;
begin
  // This procedure stores the value selected from the garage popup menu
  // in the numgarage  variable for later use
  if (Sender as TMenuItem).Caption = '&Any' then
  begin
    numgarage := -1;
  end
  else
  begin
    holder := (Sender as TMenuItem).Caption;
    numgarage := StrToInt(holder[2]);
  end;
  resetfilter;
end;

procedure TLoft.garageMouseEnter(Sender: TObject);
begin
  pnlMore.Cursor := crHandPoint;
  pnlFilter.Cursor := crHandPoint;
end;

procedure TLoft.garageMouseLeave(Sender: TObject);
begin
  pnlMore.Cursor := crDefault;
  pnlFilter.Cursor := crDefault;
end;

procedure TLoft.greet;
var
  GreetingFile: TextFile;
  GreetingLines: TStringList;
  RandomIndex: Integer;
  GreetingText: string;
  EmailToFind: string;
  UserName: string;
  UserFound: Boolean;
  Line: string;
  i: Integer;
begin
  // Essentially just grabbing the user's name from the db and
  // the welcome message from the textfile and putting them together

  GreetingLines := TStringList.Create;
  try
    // Load Greeting.txt and select a random line
    AssignFile(GreetingFile, 'Greeting.txt');
    Reset(GreetingFile);
    try
      while not Eof(GreetingFile) do
      begin
        ReadLn(GreetingFile, Line);
        GreetingLines.Add(Line);
      end;
    finally
      CloseFile(GreetingFile);
    end;
    // Choosing random greetinsg
    RandomIndex := Random(GreetingLines.Count);
    GreetingText := GreetingLines[RandomIndex];

    // Get the email from edtEmail
    EmailToFind := edtEmail.text;
    UserFound := false;

    // Searching for the user in the database
    srcLoft.tblUser.First;
    while not srcLoft.tblUser.Eof do
    begin
      if srcLoft.tblUser['Email'] = EmailToFind then
      begin
        UserName := srcLoft.tblUser['UName'];
        sUID := srcLoft.tblUser['UID'];
        UserFound := true;
        Break;
      end;
      srcLoft.tblUser.Next;
    end;

    if UserFound = false then
    begin
      ShowMessage('User not found.');
      exit;
    end;

    // Insert the user's name into the greeting text
    i := Pos(',', GreetingText);
    if i > 0 then
    begin
      GreetingText := Copy(GreetingText, 1, i + 1) + UserName +
        Copy(GreetingText, i + 2, Length(GreetingText));
    end;

    lblGreet.Caption := GreetingText;
    delayTimer.Enabled := true;
    // Now changing the login and signup icons to the logged in icons
    imgHome.Visible := true;
    imgBookmark.Visible := true;
    imgProfile.Visible := true;
    btnSignup.Visible := false;
    btnLogin.Visible := false;
    imgHelp.Visible := true;
    // reloading the scollbox to show saved properties
    for i := ScrollBox1.ControlCount - 1 downto 0 do
    begin
      if ScrollBox1.Controls[i] is TAdvPanel then
      begin
        TAdvPanel(ScrollBox1.Controls[i]).Free;
      end;
    end;
    // positioning label
    lblGreet.Left := (pnlLogin.Width - lblGreet.Width) div 2;
    // Using a try finally to ensure that the stringlist is freed even if an error occurs
  finally
    GreetingLines.Free;
  end;

end;

procedure TLoft.GreetTimerTimer(Sender: TObject);
var
  StepSize: Integer;
  PanelBottom: Integer;
begin
  StepSize := 20;
  PanelBottom := pnlGreet.Top + pnlGreet.Height;
  pnlGreet.Top := pnlGreet.Top - StepSize;

  if PanelBottom <= 0 then
  begin
    GreetTimer.Enabled := false;
    pnlGreet.Visible := false;
  end;
end;

procedure TLoft.hover(Sender: TObject);
begin
  (Sender as TImage).Parent.Cursor := crHandPoint;
end;

procedure TLoft.hoverleave(Sender: TObject);
begin
  (Sender as TImage).Parent.Cursor := crDefault;
end;

procedure TLoft.imgSignupMouseEnter(Sender: TObject);
begin
  pnlSignup.Cursor := crHandPoint;
end;

procedure TLoft.imgSignupMouseLeave(Sender: TObject);
begin
  pnlSignup.Cursor := crDefault;
end;

procedure TLoft.imgBookmarkClick(Sender: TObject);
begin
  Saved.ShowModal;
  // Logging
  if bLoggedin = true then
  begin
    LogUserAction('Viewed saved listings');
  end;
end;

procedure TLoft.imgBookmarkMouseEnter(Sender: TObject);
begin
  pnlHead.Cursor := crHandPoint;
end;

procedure TLoft.imgBookmarkMouseLeave(Sender: TObject);
begin
  pnlHead.Cursor := crDefault;
end;

procedure TLoft.imgHelpClick(Sender: TObject);
begin
  Loft.LogUserAction('Viewed Help page');
  Profile.Show;
end;

procedure TLoft.imgHomeMouseEnter(Sender: TObject);
begin
  pnlHead.Cursor := crHandPoint;
end;

procedure TLoft.imgHomeMouseLeave(Sender: TObject);
begin
  pnlHead.Cursor := crDefault;
end;

procedure TLoft.imgLoginBackClick(Sender: TObject);
begin
  edtPassword.Clear;
  edtEmail.Clear;
  pnlLogin.Visible := false;
  //
  // re-enabling all other panels
  pnlFilter.Enabled := true;
  ScrollBox1.Enabled := true;
  pnlSearch.Enabled := true;
end;

procedure TLoft.imgLoginBackMouseEnter(Sender: TObject);
begin
  pnlLogin.Cursor := crHandPoint;
end;

procedure TLoft.imgLoginBackMouseLeave(Sender: TObject);
begin
  pnlLogin.Cursor := crDefault;
end;

procedure TLoft.imgLoginClick(Sender: TObject);
var
  i: Integer;
  exists: Boolean;
begin
  exists := false;
  srcLoft.tblUser.First;

  if Length(edtEmail.text) = 0 then
  begin
    ShowMessage('Please Enter Email');
  end
  else if Length(edtPassword.text) = 0 then
  begin
    ShowMessage('Please Enter Password');
  end
  else if (Length(edtPassword.text) > 0) and (Length(edtEmail.text) > 0) then
  begin
    for i := 1 to srcLoft.tblUser.RecordCount do
    begin
      if (Lowercase(edtEmail.text) = Lowercase(srcLoft.tblUser['Email'])) and
        (edtPassword.text = srcLoft.tblUser['Password']) then
      begin
        exists := true;
        // Storing UID for later use
        UID := srcLoft.tblUser['UID'];
        bLoggedin := true;
        // re-enabling all other panels
        pnlFilter.Enabled := true;
        ScrollBox1.Enabled := true;
        pnlSearch.Enabled := true;
        pnlLogin.Visible := false;
        // Show Welcome Message and change icons
        pnlGreet.Visible := true;
        pnlSignup.Visible := false;
        pnlLogin.Visible := false;
        pnlGreet.Top := (ClientHeight - pnlGreet.Height) div 2;
        pnlGreet.Left := (ClientWidth - pnlGreet.Width) div 2;
        // showing welcome message on pnlGreet and changing icons
        greet;
      end;
      srcLoft.tblUser.Next;
    end;
    if bLoggedin = false then
    begin
      srcLoft.tblListing.First;
      for i := 1 to srcLoft.tblUser.RecordCount do
      begin
        if (Lowercase(edtEmail.text) = Lowercase(srcLoft.tblUser['Email'])) then
        begin
          ShowMessage('Incorrect Password');
          exists := true;
          break
        end
        else if (i = srcLoft.tblUser.RecordCount) and (exists = false) then
        begin
          ShowMessage('Account not found');
          Break
        end;
        srcLoft.tblListing.Next
      end;
    end;

  end;
end;

procedure TLoft.imgProfileClick(Sender: TObject);
begin
  Loft.LogUserAction('Viewed Profile page');
  Help.Show;
end;

procedure TLoft.imgProfileMouseEnter(Sender: TObject);
begin
  pnlHead.Cursor := crHandPoint;
end;

procedure TLoft.imgProfileMouseLeave(Sender: TObject);
begin
  pnlHead.Cursor := crDefault;
end;

procedure TLoft.imgSearchClick(Sender: TObject);
begin
  search(edtSearch.text, buy, maxPrice, minPrice, numbathroom, numbedroom,
    numgarage, minsqFoot, maxsqFoot, pool);
end;

procedure TLoft.imgSearchMouseEnter(Sender: TObject);
begin
  pnlSearch.Cursor := crHandPoint;
end;

procedure TLoft.imgSearchMouseLeave(Sender: TObject);
begin
  pnlSearch.Cursor := crDefault;
end;

procedure TLoft.imgSignupBackClick(Sender: TObject);
begin
  pnlSignup.Visible := false;
  edtName.Clear;
  Surname.Clear;
  edtPhone.Clear;
  edtSetEmail.Clear;
  edtSetPass.Clear;
  edtConfirmPass.Clear;
  // re-enabling all other panels
  pnlFilter.Enabled := true;
  ScrollBox1.Enabled := true;
  pnlSearch.Enabled := true;
end;

procedure TLoft.imgSignupBackMouseEnter(Sender: TObject);
begin
  pnlSignup.Cursor := crHandPoint;
end;

procedure TLoft.imgSignupBackMouseLeave(Sender: TObject);
begin
  pnlSignup.Cursor := crDefault;
end;

procedure TLoft.imgSignupClick(Sender: TObject);
var
  valid: Boolean;
  i, v: Integer;
  LastUID: string;
  NewUID: string;
  NumericPart: Integer;
begin
  valid := false;

  // VALIDATION
  // in hindsight just looping through this panel's edit field components
  // wouldve been faster
  if (Length(edtName.text) = 0) then
  begin
    ShowMessage('Name Required');
  end
  else if (Length(Surname.text) = 0) then
  begin
    ShowMessage('Surame Required');
  end
  else if (Length(edtPhone.text) = 0) then
  begin
    ShowMessage('Phone Number Required');
  end
  else if (Length(edtSetEmail.text) = 0) then
  begin
    ShowMessage('Email Required');
  end
  else if (Length(edtSetPass.text) = 0) then
  begin
    ShowMessage('Password Required');
  end
  else if (Length(edtConfirmPass.text) = 0) then
  begin
    ShowMessage('Repeat Password');
  end
  else if (edtConfirmPass.text <> edtSetPass.text) then
  begin
    (edtConfirmPass.Clear);
    ShowMessage('Passwords do not match');

  end
  else
  begin
    valid := true;
  end;
  // Phone Number Length  validation
  if Length(edtPhone.text) <> 10 then
  begin
    ShowMessage('Phone number must be 10 digits long.');
    valid := false;
  end;
  srcLoft.tblUser.First;
  for i := 1 to srcLoft.tblUser.RecordCount do
  begin
    if srcLoft.tblUser['Email'] = edtSetEmail.text then
    begin
      ShowMessage('Existing account found');
      valid := false;
      exit
    end;

    srcLoft.tblUser.Next;
  end;

  if valid = true then
  begin
    begin
      // passwords validation
      if validatePass(edtSetPass.text) then
      begin
        valid := true;
      end
      else
      begin
        valid := false;
      end;
    end;
  end;

  // Making sure that the user is not using a throwway/disposable email
  for i := 1 to Length(Domains) do
  begin
    if (AnsiContainsStr(edtSetEmail.text, Domains[i])) then
    begin
      edtSetEmail.Clear;
      ShowMessage('Invalid Email');
      valid := false;
    end;
  end;

  //
  if valid = true then
  begin

    ShowMessage('A code has been sent to ' + edtSetEmail.text + #13 +
      'enter code to verify');
    if verifyEmail(edtSetEmail.text) then
    begin

      // Adding info to user field in db
      begin
        // Check if the table is empty
        if srcLoft.tblUser.IsEmpty then
        begin
          // If the table is empty, start with the first UID
          NumericPart := 1;
        end
        else
        begin
          // Getting the last UID bc for some reason .last isnt working
          srcLoft.tblUser.First;
          for v := 1 to srcLoft.tblUser.RecordCount do
          begin
            if v = srcLoft.tblUser.RecordCount then
            begin
              LastUID := IntToStr(v);
              Break
            end;
            srcLoft.tblUser.Next;
          end;
          // Extracting the numeric part of the UID and incrementing it
          NumericPart := StrToInt(LastUID);
          Inc(NumericPart);
        end;

        // Format the new UID with leading zeros
        NewUID := 'U' + Format('%.7d', [NumericPart]);
        ShowMessage(NewUID);
        // Add a new record
        srcLoft.tblUser.Append;
        srcLoft.tblUser['UID'] := NewUID;
        srcLoft.tblUser['UName'] := edtName.text;
        srcLoft.tblUser['USurname'] := Surname.text;
        srcLoft.tblUser['Email'] := Lowercase(edtSetEmail.text);
        srcLoft.tblUser['Buyer'] := true;
        srcLoft.tblUser['Phone'] := edtPhone.text;
        srcLoft.tblUser['Password'] := edtSetPass.text;
        srcLoft.tblUser.Post;

        ShowMessage('Account Created!');

        // Showing the login panel now
        pnlLogin.Visible := true;
        pnlSignup.Visible := false;
        pnlLogin.Top := (ClientHeight - pnlLogin.Height) div 2;
        pnlLogin.Left := (ClientWidth - pnlLogin.Width) div 2;

        // Disable all other panels to force the user to close the panel before continuing
        pnlFilter.Enabled := false;
        ScrollBox1.Enabled := false;
        pnlSearch.Enabled := false;
      end;
    end;
  end;
end;

procedure TLoft.lblSignupClick(Sender: TObject);
begin
  pnlSignup.Visible := true;
  pnlLogin.Visible := false;
  pnlSignup.Top := (ClientHeight - pnlSignup.Height) div 2;
  pnlSignup.Left := (ClientWidth - pnlSignup.Width) div 2;
end;

procedure TLoft.lblSignupMouseEnter(Sender: TObject);
begin
  pnlLogin.Cursor := crHandPoint;
end;

procedure TLoft.lblSignupMouseLeave(Sender: TObject);
begin
  pnlLogin.Cursor := crHandPoint;
end;

procedure TLoft.lbxSearchClick(Sender: TObject);
begin
  // Set the Edit field text to the selected ListBox item text
  edtSearch.text := lbxSearch.Items[lbxSearch.ItemIndex];
  lbxSearch.Clear;
  lbxSearch.Visible := false;
end;

procedure TLoft.lbxSearchMouseEnter(Sender: TObject);
begin
  lbxSearch.Cursor := crHandPoint;
end;

procedure TLoft.lbxSearchMouseLeave(Sender: TObject);
begin
  lbxSearch.Cursor := crDefault
end;

procedure TLoft.LogUserAction(Action: string);
var
  LogText: string;
begin
  LogText := Format('%s - User %s performed action: %s',
    [DateTimeToStr(Now), UID, Action]);
  writeToTextfile('user_actions.log.txt', LogText);
end;

procedure TLoft.maxClick(Sender: TObject);
begin
  // Making menu close when the button is clicked a second time
  // Buy Section
  if buy = true then
  begin
    max.PopupMenu := maxBuyMenu;
    if filterClicked = false then
    begin
      maxBuyMenu.Popup((max.Left + round(max.Width * 0.5)),
        round(pnlFilter.Top + max.Height * 1.5));
      filterClicked := true;
    end
    else if filterClicked = true then
    begin
      maxBuyMenu.CloseMenu;
      filterClicked := false;
    end;
  end
  else if buy = false then
  begin
    // Rent section
    max.PopupMenu := maxRentMenu;
    if filterClicked = false then
    begin
      maxRentMenu.Popup((max.Left + round(max.Width * 0.5)),
        round(pnlFilter.Top + max.Height * 1.5));
      filterClicked := true;
    end;
    if filterClicked = true then
    begin
      maxRentMenu.CloseMenu;
      filterClicked := false;
    end;
  end;
end;

procedure TLoft.maxMouseEnter(Sender: TObject);
begin
  pnlFilter.Cursor := crHandPoint;
end;

procedure TLoft.maxMouseLeave(Sender: TObject);
begin
  pnlFilter.Cursor := crDefault;
end;

procedure TLoft.maxPriceItem(Sender: TObject);
var
  holder: string;
begin
  // This procedure stores the value selected from the min rent or min buy popup menu
  // in the  minPrice varible for later use
  if (Sender as TMenuItem).Caption = '&Any' then
  begin
    maxPrice := -1
  end
  else
  begin
    holder := (Sender as TMenuItem).Caption;
    // removing the spaces, 'R' and ' ' from the caption so it's a valid integer
    holder := stringreplace(holder, ' ', '', [rfReplaceAll]);
    holder := stringreplace(holder, 'R', '', [rfReplaceAll]);
    holder := stringreplace(holder, '&', '', [rfReplaceAll]);
    maxPrice := StrToInt(holder);
  end;
  resetfilter;
end;

procedure TLoft.maxsqItem(Sender: TObject);
var
  holder: string;
begin
  // This procedure stores the value selected from the bathroom popup menu
  // in the numbathroom  variable for later use
  if (Sender as TMenuItem).Caption = '&Any' then
  begin
    maxsqFoot := -1;
    edtMaxft.text := 'Any';
  end
  else
  begin
    holder := (Sender as TMenuItem).Caption;
    // removing the spaces, 'R' and ' ' from the caption so it's a valid integer
    holder := stringreplace(holder, '&', '', [rfReplaceAll]);
    edtMaxft.text := holder;
    holder := stringreplace(holder, '+', '', [rfReplaceAll]);
    maxsqFoot := StrToInt(holder);
  end;
  resetfilter;
end;

procedure TLoft.minClick(Sender: TObject);
begin
  // Making menu close when the button is clicked a second time
  // Buy Section
  if buy = true then
  begin
    min.PopupMenu := minBuyMenu;
    if filterClicked = false then
    begin
      minBuyMenu.Popup((min.Left + round(min.Width * 0.5)),
        round(pnlFilter.Top + min.Height * 1.5));
      filterClicked := true;
    end
    else if filterClicked = true then
    begin
      minBuyMenu.CloseMenu;
      filterClicked := false;
    end;
  end
  else if buy = false then
  begin
    // Rent section
    min.PopupMenu := minRentMenu;
    if filterClicked = false then
    begin
      minRentMenu.Popup((min.Left + round(min.Width * 0.5)),
        round(pnlFilter.Top + min.Height * 1.5));
      filterClicked := true;
    end;
    if filterClicked = true then
    begin
      minRentMenu.CloseMenu;
      filterClicked := false;
    end;
  end;
end;

procedure TLoft.minMouseEnter(Sender: TObject);
begin
  pnlFilter.Cursor := crHandPoint;
end;

procedure TLoft.minMouseLeave(Sender: TObject);
begin
  pnlFilter.Cursor := crDefault;
end;

procedure TLoft.minPriceItem(Sender: TObject);
var
  holder: string;
begin
  // This procedure stores the value selected from the min rent or min buy popup menu
  // in the  minPrice varible for later use
  if (Sender as TMenuItem).Caption = '&Any' then
  begin
    minPrice := -1
  end
  else
  begin
    holder := (Sender as TMenuItem).Caption;
    // removing the spaces, 'R' and ' ' from the caption so it's a valid integer
    holder := stringreplace(holder, ' ', '', [rfReplaceAll]);
    holder := stringreplace(holder, 'R', '', [rfReplaceAll]);
    holder := stringreplace(holder, '&', '', [rfReplaceAll]);
    minPrice := StrToInt(holder);
  end;
  resetfilter;
end;

procedure TLoft.minSqItem(Sender: TObject);
var
  holder: string;
begin
  // This procedure stores the value selected from the bathroom popup menu
  // in the numbathroom  variable for later use
  if (Sender as TMenuItem).Caption = '&Any' then
  begin
    minsqFoot := -1;
    edtMinFt.text := 'Any';
  end
  else
  begin
    holder := (Sender as TMenuItem).Caption;
    // removing the spaces, 'R' and ' ' from the caption so it's a valid integer
    holder := stringreplace(holder, '&', '', [rfReplaceAll]);
    edtMinFt.text := holder;
    holder := stringreplace(holder, '+', '', [rfReplaceAll]);
    minsqFoot := StrToInt(holder);
  end;
  resetfilter;
end;

procedure TLoft.moreClick(Sender: TObject);
begin
  SlideSpeed := 10;

  if slided = false then
  begin
    slideTimer.Enabled := true;
    // Start the timer for sliding down animation
    slided := true;
    more.Picture.LoadFromFile('Images\Filter\less.png');
  end
  else if slided = true then
  begin
    slideTimer2.Enabled := true;
    // Start the timer for sliding up animation
    slided := false;
    more.Picture.LoadFromFile('Images\Filter\more.png');
  end;
end;

procedure TLoft.moreMouseEnter(Sender: TObject);
begin
  pnlFilter.Cursor := crHandPoint;
end;

procedure TLoft.moreMouseLeave(Sender: TObject);
begin
  pnlFilter.Cursor := crDefault;
end;

procedure TLoft.No1Click(Sender: TObject);
begin
  pool := false;
end;

procedure TLoft.openDetails(Sender: TObject);
begin
  DetailLID := (Sender as TImage).Parent.Name;
  Details.ShowModal;

  // logging
  if bLoggedin = true then
  begin
    LogUserAction('Clicked on listing: ' + (Sender as TImage).Parent.Name);
  end;
end;

procedure TLoft.pnlFilterClick(Sender: TObject);
begin
  resetfilter;
end;

procedure TLoft.pnlHeadClick(Sender: TObject);
begin
  resetfilter;
end;

procedure TLoft.pnlMoreClick(Sender: TObject);
begin
  resetfilter;
end;

procedure TLoft.pnlSearchClick(Sender: TObject);
begin
  resetfilter;
end;

procedure TLoft.poolItem(Sender: TObject);
begin
  // This procedure stores the value selected from the pool popup menu
  // in the  pool varible for later use
  if (Sender as TMenuItem).Caption = '&Yes' then
  begin
    pool := true;
  end
  else if (Sender as TMenuItem).Caption = '&No' then
  begin
    pool := false;
  end;
  resetfilter;
end;

procedure TLoft.poolsClick(Sender: TObject);
begin
  // Handles the opening and posiiton of this button's popup
  if filterClicked = false then
  begin
    PoolMenu.Popup((pools.Left + round(pools.Width * 0.5)),
      round(pnlMore.Top + pools.Height * 1.5));
    filterClicked := true;
  end
  else if filterClicked = true then
  begin
    PoolMenu.CloseMenu;
    filterClicked := false;
  end;
end;

procedure TLoft.poolsMouseEnter(Sender: TObject);
begin
  pnlMore.Cursor := crHandPoint;
  pnlFilter.Cursor := crHandPoint;
end;

procedure TLoft.poolsMouseLeave(Sender: TObject);
begin
  pnlMore.Cursor := crDefault;
  pnlFilter.Cursor := crDefault;
end;

procedure TLoft.Pricehighesttolowest1Click(Sender: TObject);
begin
  sortby := 'PDes'
end;

procedure TLoft.Pricelowesttoheighest1Click(Sender: TObject);
begin
  sortby := 'PAsc'
end;

procedure TLoft.resetfilter;
begin
  // This just handles closing and opening of popupmenus of different components
  filterClicked := false;
end;

procedure TLoft.search(address: string; buy: Boolean;
  max, min, bathroom, bedrooms, garage, minsqFoot, maxsqFoot: Integer;
  pool: Boolean);
var
  i, j: Integer;
  province, city, surburb, location: string;
  posComma: Integer;
  PropertyPanel: TAdvPanel;
  ImgProperty, ImgBeds, ImgBaths, ImgCars, ImgSqFootage, imgBookmark: TImage;
  LblPrice, LblBeds, LblBaths, LblCars, LblSqFootage: TLabel;
  iPanelTop: Integer;
  sortField: string;
begin
  // Clearing existing panels in the ScrollBox before
  // making new ones
  for i := ScrollBox1.ControlCount - 1 downto 0 do
  begin
    if ScrollBox1.Controls[i] is TAdvPanel then
    begin
      TAdvPanel(ScrollBox1.Controls[i]).Free;
    end;
  end;
  iPanelTop := 0;
  // WHOO. the meat and potatoes! this procedure is in charge of a good half
  // of the programs usefulness. It should search the databse for properties
  // that fit the filter criteria.

  // It should then dynamically create panels with the propertes pictures and some
  // summary information
  // LE GOOO!

  /// //////////////////////////////////////
  /// ////////////////////////////////// ///
  /// /////CAUTION IMPORTANT CODE AHEAD//////
  /// /////////////////////////////////////
  /// /////////////////////////////////////

  location := address;
  posComma := Pos(',', location);
  province := Copy(location, 1, posComma - 1);
  Delete(location, 1, posComma);
  posComma := Pos(',', location);
  city := Copy(location, 1, posComma - 1);
  Delete(location, 1, posComma);
  posComma := Pos(',', location);
  surburb := location;

  srcLoft.tblListing.open;

  // Determine the sorting field based on the global variable
  if sortby = 'PAsc' then
    sortField := 'Price ASC'
  else if sortby = 'PDes' then
    sortField := 'Price DESC'
  else if sortby = 'SAsc' then
    sortField := 'SqFoot ASC'
  else if sortby = 'SDes' then
    sortField := 'SqFoot DESC';

  // Sort the dataset
  if sortby <> 'Default' then
  begin
    srcLoft.tblListing.sort := sortField;
  end;

  srcLoft.tblListing.First;
  for i := 1 to srcLoft.tblListing.RecordCount do
  begin
    // Applying filters. Damn this is a big if statement. it was a pain to write
    if (srcLoft.tblListing['Province'] = province) and
      (srcLoft.tblListing['City'] = city) and
      (srcLoft.tblListing['Surburb'] = surburb) and
      ((bedrooms = -1) or (srcLoft.tblListing['Bedrooms'] = bedrooms)) and
      ((garage = -1) or (srcLoft.tblListing['Garage'] = garage)) and
      ((bathroom = -1) or (srcLoft.tblListing['Bathrooms'] = bathroom)) and
      ((minsqFoot = -1) or (srcLoft.tblListing['SqFoot'] >= minsqFoot)) and
      ((maxsqFoot = -1) or (srcLoft.tblListing['SqFoot'] <= maxsqFoot)) and
      ((min = -1) or (srcLoft.tblListing['Price'] >= min)) and
      ((max = -1) or (srcLoft.tblListing['Price'] <= max)) and
      ((pool = false) or (srcLoft.tblListing['Pool'] = pool)) then

    begin
      // Create the main panel
      PropertyPanel := TAdvPanel.Create(ScrollBox1);
      PropertyPanel.Parent := ScrollBox1;
      PropertyPanel.Name := srcLoft.tblListing['LID'];
      PropertyPanel.Width := round(ScrollBox1.Width * 0.7);
      PropertyPanel.ParentBackground := false;
      PropertyPanel.Color := $004D91FF;
      PropertyPanel.BorderWidth := 1;
      PropertyPanel.BorderColor := $004D91FF;
      PropertyPanel.ColorMirror := clWhite;
      PropertyPanel.ColorMirrorTo := clWhite;
      PropertyPanel.ColorTo := clWhite;
      PropertyPanel.BorderShadow := true;
      PropertyPanel.DoubleBuffered := true;
      PropertyPanel.Align := alNone;
      PropertyPanel.Height := round(ScrollBox1.Height * 1.4);
      PropertyPanel.Top := iPanelTop; // Set the top position
      PropertyPanel.Left := (ScrollBox1.Width - PropertyPanel.Width) div 2;
      PropertyPanel.BevelOuter := bvNone;

      // Update panelTop for the next panel
      iPanelTop := iPanelTop + PropertyPanel.Height + 10;

      // Create and load the property image
      ImgProperty := TImage.Create(PropertyPanel);
      ImgProperty.Parent := PropertyPanel;
      ImgProperty.Width := round(PropertyPanel.Width * 0.7);
      ImgProperty.Height := round(PropertyPanel.Height * 0.7);
      ImgProperty.Picture.LoadFromFile(srcLoft.tblListing['Image']);
      ImgProperty.Stretch := true;
      ImgProperty.Top := 13;
      ImgProperty.Left := (PropertyPanel.Width - ImgProperty.Width) div 2;
      ImgProperty.OnMouseEnter := hover;
      ImgProperty.OnMouseLeave := hoverleave;
      ImgProperty.OnClick := openDetails;

      // Create the price label
      LblPrice := TLabel.Create(PropertyPanel);
      LblPrice.Parent := PropertyPanel;
      LblPrice.Caption := FormatFloat('R#,##', srcLoft.tblListing['Price']);
      LblPrice.Top := ImgProperty.Height + 20;
      LblPrice.Left := ImgProperty.Left;
      LblPrice.Font.Size := 35;
      LblPrice.Font.Color := $004D91FF;
      LblPrice.Font.Style := [fsBold];

      // Create and load the beds image
      ImgBeds := TImage.Create(PropertyPanel);
      ImgBeds.Parent := PropertyPanel;
      ImgBeds.Proportional := true;
      ImgBeds.Width := 37;
      ImgBeds.Height := 37;
      ImgBeds.Picture.LoadFromFile('Images\Property Icons\bed.png');
      ImgBeds.Top := LblPrice.Top + LblPrice.Height + 20;
      ImgBeds.Left := ImgProperty.Left;

      // Create label for beds
      LblBeds := TLabel.Create(PropertyPanel);
      LblBeds.Parent := PropertyPanel;
      LblBeds.Caption := srcLoft.tblListing['Bedrooms'];
      LblBeds.Top := ImgBeds.Top;
      LblBeds.Font.Size := 20;
      LblBeds.Left := ImgBeds.Left + ImgBeds.Width + 10;

      // Create and load the baths image
      ImgBaths := TImage.Create(PropertyPanel);
      ImgBaths.Parent := PropertyPanel;
      ImgBaths.Proportional := true;
      ImgBaths.Width := 37;
      ImgBaths.Height := 37;
      ImgBaths.Picture.LoadFromFile('Images\Property Icons\bathtub.png');
      ImgBaths.Top := ImgBeds.Top;
      ImgBaths.Left := LblBeds.Left + LblBeds.Width + 10;

      // Create label for baths
      LblBaths := TLabel.Create(PropertyPanel);
      LblBaths.Parent := PropertyPanel;
      LblBaths.Caption := srcLoft.tblListing['Bathrooms'];
      LblBaths.Top := ImgBaths.Top;
      LblBaths.Font.Size := 20;
      LblBaths.Left := ImgBaths.Left + ImgBaths.Width + 10;

      // Create and load the cars image
      ImgCars := TImage.Create(PropertyPanel);
      ImgCars.Parent := PropertyPanel;
      ImgCars.Proportional := true;
      ImgCars.Width := 37;
      ImgCars.Height := 37;
      ImgCars.Picture.LoadFromFile('Images\Property Icons\car.png');
      ImgCars.Top := ImgBeds.Top;
      ImgCars.Left := LblBaths.Left + LblBaths.Width + 10;

      // Create label for cars
      LblCars := TLabel.Create(PropertyPanel);
      LblCars.Parent := PropertyPanel;
      LblCars.Caption := srcLoft.tblListing['Garage'];
      LblCars.Top := ImgCars.Top;
      LblCars.Font.Size := 20;
      LblCars.Left := ImgCars.Left + ImgCars.Width + 10;

      // Create and load the sqFootage image
      ImgSqFootage := TImage.Create(PropertyPanel);
      ImgSqFootage.Parent := PropertyPanel;
      ImgSqFootage.Proportional := true;
      ImgSqFootage.Width := 37;
      ImgSqFootage.Height := 37;
      ImgSqFootage.Picture.LoadFromFile('Images\Property Icons\area.png');
      ImgSqFootage.Top := ImgBeds.Top;
      ImgSqFootage.Left := LblCars.Left + LblCars.Width + 10;

      // Create label for sqFootage
      LblSqFootage := TLabel.Create(PropertyPanel);
      LblSqFootage.Parent := PropertyPanel;
      LblSqFootage.Caption := srcLoft.tblListing['SqFoot'];;
      LblSqFootage.Top := ImgSqFootage.Top;
      LblSqFootage.Font.Size := 20;
      LblSqFootage.Left := ImgSqFootage.Left + ImgSqFootage.Width + 10;

      // Create and load the bookmark image
      imgBookmark := TImage.Create(PropertyPanel);
      imgBookmark.Parent := PropertyPanel;
      imgBookmark.Proportional := true;
      imgBookmark.Width := 41;
      imgBookmark.Height := 40;
      imgBookmark.OnMouseEnter := hover;
      imgBookmark.OnMouseLeave := hoverleave;
      imgBookmark.OnClick := bookMark;
      // checking if the property is already saved or not
      imgBookmark.Picture.LoadFromFile('Images\Property Icons\notBookmark.png');
      begin
        srcLoft.tblSavedListings.First;
        for j := 1 to srcLoft.tblSavedListings.RecordCount do
        begin
          if (srcLoft.tblSavedListings['UID'] = UID) AND
            (srcLoft.tblSavedListings['LID'] = PropertyPanel.Name) then
          BEGIN
            imgBookmark.Picture.LoadFromFile
              ('Images\Property Icons\yesBookmark.png');
          end;
          srcLoft.tblSavedListings.Next;
        end;
      end;
      imgBookmark.Top := LblPrice.Top;
      imgBookmark.Left := ImgProperty.Left + ImgProperty.Width -
        imgBookmark.Width;
    end;
    srcLoft.tblListing.Next;
  end;
  if ScrollBox1.ControlCount = 1 then
  begin
    ShowMessage('No matching properties found.' + #13 +
      'Consider changing filters or widening search area');
    imgBanner.Visible := true;
  end
  else
  begin
    imgBanner.Visible := false;
  end;
end;

procedure TLoft.setHeader;
var
  filter_length, gap: Integer;
begin
  // positioning elements  via code for responsive design
  // Header elements
  pnlHead.Width := formWidth;
  imgOutline.Width := formWidth;
  imgOutline.Align := alTop;
  imgOutline.Picture.LoadFromFile('Images/Header/headbar.png');
  imgOutline.Stretch := true;
  imgOutline.Proportional := false;
  imgProfile.Top := imgLogo.Top + 3;
  imgProfile.Left := btnSignup.Left + 50;
  imgBookmark.Top := imgProfile.Top;
  imgBookmark.Left := imgProfile.Left - imgBookmark.Width - 20;
  imgHome.Top := imgProfile.Top;
  imgHome.Left := imgBookmark.Left - imgHome.Width - 20;
  imgHelp.Top := imgProfile.Top;
  imgHelp.Left := imgHome.Left - imgHelp.Width - 20;
  // Search Bar  elements
  pnlSearch.Top := pnlHead.Height + 10;
  imgSearchBar.Height := pnlSearch.Height - 40;
  imgSearchBar.Width := round(ClientWidth * 0.60);
  imgSearchBar.Left := (ClientWidth div 2) - round(ClientWidth * 0.3);
  imgSearchBar.Stretch := true;
  imgSearchBar.Proportional := false;
  edtSearch.Width := 100;
  edtSearch.Left := imgSearchBar.Left + round(imgSearchBar.Width * 0.20);
  imgSearch.Height := pnlSearch.Height - round(pnlSearch.Height * 0.60);
  imgSearch.Top := (pnlSearch.Height div 2) - imgSearch.Height + 3;
  imgSearch.Left := imgSearchBar.Left + imgSearchBar.Width -
    imgSearch.Width - 20;
  // search bar suggestions list
  lbxSearch.Width := imgSearchBar.Width;
  lbxSearch.Left := imgSearchBar.Left;
  lbxSearch.Top := pnlSearch.Top + imgSearchBar.Height + 3;
  // filter elements
  filter_length := imgSearchBar.Width;
  gap := (filter_length div 7);
  buy_rent.Left := imgSearchBar.Left;
  max.Left := buy_rent.Left + buy_rent.Width + gap;
  min.Left := max.Left + max.Width + gap;
  bedrooms.Left := min.Left + min.Width + gap;
  more.Left := bedrooms.Left + bedrooms.Width + gap;
  // extra filter options
  garage.Left := buy_rent.Left;
  sqFoot.Left := max.Left;
  bathroom.Left := min.Left;
  pools.Left := bedrooms.Left;
  sort.Left := more.Left;

end;

procedure TLoft.Sizelargesttosmallest1Click(Sender: TObject);
begin
  sortby := 'SDes'
end;

procedure TLoft.Sizesmallestolargest1Click(Sender: TObject);
begin
  sortby := 'SAsc'
end;

procedure TLoft.slideTimer2Timer(Sender: TObject);
var
  targetTop: Integer;
begin

  // Set the target position for sliding up
  targetTop := -70;

  // Slide sqFoot button
  if sqFoot.Top > targetTop then
    sqFoot.Top := sqFoot.Top - SlideSpeed
  else
    sqFoot.Top := targetTop;

  // Slide Garage button
  if garage.Top > targetTop then
    garage.Top := garage.Top - SlideSpeed
  else
    garage.Top := targetTop;

  // Slide Bathroom button
  if bathroom.Top > targetTop then
    bathroom.Top := bathroom.Top - SlideSpeed
  else
    bathroom.Top := targetTop;

  // Slide Pool button
  if pools.Top > targetTop then
    pools.Top := pools.Top - SlideSpeed
  else
    pools.Top := targetTop;

  // Slide Sort button
  if sort.Top > targetTop then
    sort.Top := sort.Top - SlideSpeed
  else
    sort.Top := targetTop;

  // Check if sliding animation is complete
  if (sqFoot.Top = targetTop) and (garage.Top = targetTop) then
    slideTimer2.Enabled := false;
  // Stop the timer when sliding up is done
end;

procedure TLoft.slideTimerTimer(Sender: TObject);
var
  targetTop: Integer;
begin

  begin

    // Calculate the target position for sliding
    targetTop := 5;

    // Slide sqFoot button
    if sqFoot.Top < targetTop then
      sqFoot.Top := sqFoot.Top + SlideSpeed
    else
      sqFoot.Top := targetTop;

    // Slide Garage button
    if garage.Top < targetTop then
      garage.Top := garage.Top + SlideSpeed
    else
      garage.Top := targetTop;

    // Slide Bathroom button
    if bathroom.Top < targetTop then
      bathroom.Top := bathroom.Top + SlideSpeed
    else
      bathroom.Top := targetTop;

    // Slide Pool button
    if pools.Top < targetTop then
      pools.Top := pools.Top + SlideSpeed
    else
      pools.Top := targetTop;

    // Slide Sort button
    if sort.Top < targetTop then
      sort.Top := sort.Top + SlideSpeed
    else
      sort.Top := targetTop;

    slided := true;

    // Check if sliding animation is complete
    if (sqFoot.Top = targetTop) and (garage.Top = targetTop) then
      slideTimer.Enabled := false; // Stop the timer when sliding is done

  end;

end;

procedure TLoft.sortClick(Sender: TObject);
begin
  if filterClicked = false then
  begin
    sortMenu.Popup((sort.Left), round(pnlMore.Top + sort.Height * 1.5));
    filterClicked := true;
  end
  else if filterClicked = true then
  begin
    sortMenu.CloseMenu;
    filterClicked := false;
  end;
end;

procedure TLoft.sqFootClick(Sender: TObject);
begin
  // Positioning the sFoot panel and making it visible
  if filterClicked = false then
  begin
    pnlFeet.Visible := true;
    pnlFeet.Left := sqFoot.Left;
    pnlFeet.Top := pnlMore.Top + round(sqFoot.Height * 1.5);
    filterClicked := true;
  end
  else
  begin
    pnlFeet.Visible := false;
    filterClicked := false;
  end;
end;

procedure TLoft.sqFootMouseEnter(Sender: TObject);
begin
  pnlMore.Cursor := crHandPoint;
  pnlFilter.Cursor := crHandPoint;
end;

procedure TLoft.sqFootMouseLeave(Sender: TObject);
begin
  pnlMore.Cursor := crDefault;
  pnlFilter.Cursor := crDefault;
end;

procedure TLoft.SurnameKeyPress(Sender: TObject; var Key: Char);
begin
  // Check if the key pressed is not a letter
  // delphi said i should CharinSet
  if not CharInSet(Key, ['a' .. 'z', 'A' .. 'Z', #8, #32]) then
  begin
    // If it's not a letter, discard the key press
    Key := #0;
  end;
end;

function TLoft.validatePass(password: string): Boolean;
var
  HasUpper, HasLower, HasSpecial: Boolean;
  i: Integer;
begin
  result := false;
  // Initialize flags
  HasUpper := false;
  HasLower := false;
  HasSpecial := false;

  // Check length requirement
  if Length(password) < 8 then
  begin
    ShowMessage('Passwords must have a minimum of' + #13 + ' 8 characters');
    exit;
  end;

  // Check for uppercase, lowercase, and special characters
  for i := 1 to Length(password) do
  begin
    if password[i].IsUpper then
    begin
      HasUpper := true
    end;
    if HasUpper = false then
    begin
      ShowMessage('Passwords must have atleast 1 uppercase character');
      exit
    end;
  end;

  for i := 1 to Length(password) do
  begin
    if password[i].IsLower then
    begin
      HasLower := true
    end;
  end;
  if HasLower = false then
  begin
    ShowMessage('Passwords must have atleast 1 lowercase character');
    exit
  end;

  for i := 1 to Length(password) do
  begin
    if (not password[i].IsDigit) and (not password[i].isletter) then
    begin
      HasSpecial := true;
    end;
  end;
  if HasSpecial = false then
  begin
    ShowMessage('Passwords must have atleast 1 special character');
    exit
  end;

  // Return true if all conditions are met.
  if (HasUpper = true) AND (HasLower = true) and (HasSpecial = true) then
  begin
    result := true;
  end
  else
  begin
    result := false;
  end;

end;

function TLoft.verifyEmail(email: string): Boolean;
var
  characters: string;
  i: Integer;
  code: string;
  SMTP: TIdSMTP;
  SSLHandler: TIdSSLIOHandlerSocketOpenSSL;
  mEmail: TIdMessage;
  sInput: string;
begin
  result := false;

  // Generate random code
  characters :=
    'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*()_+-=[]{}|;:,.<>?';
  code := '';
  Randomize;
  for i := 1 to 5 do
    code := code + characters[Random(Length(characters)) + 1];

  // Dyanamically creating and setting up SMTP component
  // They have no owner (nil) SO MAKE SURE TO FREE THEM LATER to avoid memory issues
  SMTP := TIdSMTP.Create(nil);
  SSLHandler := TIdSSLIOHandlerSocketOpenSSL.Create(nil);
  mEmail := TIdMessage.Create(nil);

  try

    SMTP.Host := 'smtp.gmail.com';
    SMTP.Port := 587;
    SMTP.UserName := '2020133@settlers.org.za';
    SMTP.password := 'tbsc qkei lewb eajn';
    SMTP.IOHandler := SSLHandler;
    SMTP.UseTLS := utUseExplicitTLS;

    // Set up SSL handler
    SSLHandler.SSLOptions.Method := sslvTLSv1_2;
    SSLHandler.SSLOptions.Mode := sslmClient;
    // Set up the email
    mEmail.From.address := '2020133@settlers.org.za';
    mEmail.From.DisplayName := 'LOFT'; // changing sender name to LOFT
    mEmail.Recipients.EmailAddresses := email;
    mEmail.Subject := 'LOFT Verification Code';
    mEmail.Body.text := 'Your verification code is: ' + code;

    // Connect to the SMTP server and send the email
    try
      SMTP.Connect;
      try
        SMTP.Send(mEmail);
      finally
        SMTP.Disconnect;
      end;
    except
      on E: Exception do
      begin
        ShowMessage('Failed to send email: ' + E.Message);
        // Log the error to a file or database if needed
        // LogError(E.Message);
      end;
    end;
  finally
    SMTP.Free;
    SSLHandler.Free;
    mEmail.Free;
  end;

  // Prompt user for code
  repeat
    sInput := InputBox('Email Verification',
      'Enter the verification code:', '');
    if sInput = code then
    begin
      ShowMessage('Email verified successfully.');
      result := true;
      Break;
    end
    else if sInput = '' then
    begin
      ShowMessage('Verification canceled.');
      Break;
    end
    else
    begin
      ShowMessage('Incorrect code. Please try again.');
    end;
  until sInput = code;
end;

procedure TLoft.writeToTextfile(Filename, text: string);
var
  LogFile: TextFile;
begin
  AssignFile(LogFile, Filename);
  if FileExists(Filename) then
    // Opening existing file for appending
    Append(LogFile)
  else
    Rewrite(LogFile);

  Writeln(LogFile, text);
  CloseFile(LogFile);

end;

procedure TLoft.Yes1Click(Sender: TObject);
begin
  pool := true;
end;

end.
