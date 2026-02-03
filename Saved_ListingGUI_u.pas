unit Saved_ListingGUI_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls, AdvPanel;

type
  TSaved = class(TForm)
    pnlHead: TPanel;
    imgOutline: TImage;
    btnSignup: TImage;
    imgLogo: TImage;
    imgProfile: TImage;
    imgBookmark: TImage;
    imgHome: TImage;
    imgHeader: TImage;
    ScrollBox1: TScrollBox;
    imgHelp: TImage;
    procedure setHeader;
    procedure FormCreate(Sender: TObject);
    procedure imgHomeMouseEnter(Sender: TObject);
    procedure imgBookmarkMouseEnter(Sender: TObject);
    procedure imgProfileMouseEnter(Sender: TObject);
    procedure imgProfileMouseLeave(Sender: TObject);
    procedure imgHelpClick(Sender: TObject);
    procedure imgBookmarkMouseLeave(Sender: TObject);
    procedure imgHomeMouseLeave(Sender: TObject);
    procedure imgHomeClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure imgProfileClick(Sender: TObject);
  private
    { Private declarations }
    procedure loadSavedListings;
    procedure hover(Sender: TObject);
    procedure hoverLeave(Sender: TObject);
    procedure removeProperty(Sender: TObject);
  public
    { Public declarations }
    procedure openDetails(Sender: TObject);
  end;

var
  Saved: TSaved;
  formWidth: integer;

implementation

uses
  LoftGUI_u, dmLoft_u, DetailsGUI_u, ProfileGUI_u, HelpGUI_u;
{$R *.dfm}

procedure TSaved.FormCreate(Sender: TObject);

begin
  formWidth := clientWidth;
  setHeader;
end;

procedure TSaved.FormResize(Sender: TObject);
begin
  imgHeader.Left := (clientWidth - imgHeader.Width) div 2;
  loadSavedListings;
end;

procedure TSaved.FormShow(Sender: TObject);
begin
  loadSavedListings;
end;

procedure TSaved.hover(Sender: TObject);
begin
  (Sender as TImage).Parent.Cursor := crHandPoint;
end;

procedure TSaved.hoverLeave(Sender: TObject);
begin
  (Sender as TImage).Parent.Cursor := crDefault;
end;

procedure TSaved.imgBookmarkMouseEnter(Sender: TObject);
begin
  pnlHead.Cursor := crHandPoint;
end;

procedure TSaved.imgBookmarkMouseLeave(Sender: TObject);
begin
  pnlHead.Cursor := crDefault;
end;

procedure TSaved.imgHelpClick(Sender: TObject);
begin
  Loft.LogUserAction('Viewed Help page');
  Profile.Show;
  Saved.Close;
end;

procedure TSaved.imgHomeClick(Sender: TObject);
begin
  Loft.LogUserAction('Returned to Home');
  Saved.Close;
end;

procedure TSaved.imgHomeMouseEnter(Sender: TObject);
begin
  pnlHead.Cursor := crHandPoint;
end;

procedure TSaved.imgHomeMouseLeave(Sender: TObject);
begin
  pnlHead.Cursor := crDefault;
end;

procedure TSaved.imgProfileClick(Sender: TObject);
begin
  Loft.LogUserAction('Closed Listings page');
  Loft.LogUserAction('Viewed Profile page');
  Help.Show;
  Saved.Close;

end;

procedure TSaved.imgProfileMouseEnter(Sender: TObject);
begin
  pnlHead.Cursor := crHandPoint;
end;

procedure TSaved.imgProfileMouseLeave(Sender: TObject);
begin
  pnlHead.Cursor := crDefault;
end;

procedure TSaved.loadSavedListings;
var
  i, j, k: integer;
  PropertyPanel: TAdvPanel;
  ImgProperty, ImgBeds, ImgBaths, ImgCars, ImgSqFootage, imgRemove: TImage;
  LblPrice, LblBeds, LblBaths, LblCars, LblSqFootage: TLabel;
  panelWidth, panelHeight, padding, panelsPerRow: integer;
  currentRow, currentColumn: integer;
  LID: string;
  totalPanelWidth, availableWidth: integer;
begin
  // Clear existing panels in the ScrollBox before creating new ones
  for i := ScrollBox1.ControlCount - 1 downto 0 do
  begin
    if ScrollBox1.Controls[i] is TAdvPanel then
    begin
      TAdvPanel(ScrollBox1.Controls[i]).Free;
    end;
  end;

  // Setting the panel width, heigth and other layout things
  panelWidth := round(ScrollBox1.Width * 0.45);
  panelHeight := round(ScrollBox1.Height * 0.8);
  padding := 5; // Space between panels
  panelsPerRow := 2; // Number of panels per row

  // Initialize row and column counters
  currentRow := 0;
  currentColumn := 0;

  srcLoft.tblSavedListings.Open;
  srcLoft.tblSavedListings.First;
  for i := 1 to srcLoft.tblSavedListings.RecordCount do
  begin
    if (srcLoft.tblSavedListings['UID'] = UID) then
    begin
      LID := srcLoft.tblSavedListings['LID'];
      srcLoft.tblListing.First;
      for k := 1 to srcLoft.tblListing.RecordCount do
      begin
        if srcLoft.tblListing['LID'] = LID then
        begin

          // Create the main panel
          PropertyPanel := TAdvPanel.Create(ScrollBox1);
          PropertyPanel.Parent := ScrollBox1;
          PropertyPanel.Name := srcLoft.tblSavedListings['LID'];
          PropertyPanel.Width := panelWidth;
          PropertyPanel.ParentBackground := false;
          PropertyPanel.Color := $004D91FF;
          PropertyPanel.BorderWidth := 1;
          PropertyPanel.BorderColor := $004D91FF;
          PropertyPanel.ColorMirror := clWhite;
          PropertyPanel.ColorMirrorTo := clWhite;
          PropertyPanel.ColorTo := clWhite;
          PropertyPanel.BorderShadow := True;
          PropertyPanel.DoubleBuffered := True;
          PropertyPanel.Align := alNone;
          PropertyPanel.Height := panelHeight;
          PropertyPanel.BevelOuter := bvNone;
          PropertyPanel.Anchors := [akLeft, akTop, akRight];

          // Calculate the total width of panels including padding
          totalPanelWidth := (panelsPerRow * panelWidth) +
            ((panelsPerRow - 1) * padding);

          // Calculate the available width in the ScrollBox
          availableWidth := ScrollBox1.Width;

          // Set the panel's position based on the current row and column
          PropertyPanel.Top := currentRow * (panelHeight + padding);
          PropertyPanel.Left := ((availableWidth - totalPanelWidth) div 2) +
            (currentColumn * (panelWidth + padding));

          // Update column and row counters
          Inc(currentColumn);
          if currentColumn >= panelsPerRow then
          begin
            currentColumn := 0;
            Inc(currentRow);
          end;

          // Create and load the property image
          ImgProperty := TImage.Create(PropertyPanel);
          ImgProperty.Parent := PropertyPanel;
          ImgProperty.Width := round(PropertyPanel.Width * 0.7);
          ImgProperty.Height := round(PropertyPanel.Height * 0.7);
          ImgProperty.Picture.LoadFromFile(srcLoft.tblListing['Image']);
          ImgProperty.Stretch := True;
          ImgProperty.Top := 13;
          ImgProperty.Left := (PropertyPanel.Width - ImgProperty.Width) div 2;
          ImgProperty.OnMouseEnter := hover;
          ImgProperty.OnMouseLeave := hoverLeave;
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
          ImgBeds.Proportional := True;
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
          ImgBaths.Proportional := True;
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
          ImgCars.Proportional := True;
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
          ImgSqFootage.Proportional := True;
          ImgSqFootage.Width := 37;
          ImgSqFootage.Height := 37;
          ImgSqFootage.Picture.LoadFromFile('Images\Property Icons\area.png');
          ImgSqFootage.Top := ImgBeds.Top;
          ImgSqFootage.Left := LblCars.Left + LblCars.Width + 10;

          // Create label for sqFootage
          LblSqFootage := TLabel.Create(PropertyPanel);
          LblSqFootage.Parent := PropertyPanel;
          LblSqFootage.Caption := srcLoft.tblListing['SqFoot'];
          LblSqFootage.Top := ImgSqFootage.Top;
          LblSqFootage.Font.Size := 20;
          LblSqFootage.Left := ImgSqFootage.Left + ImgSqFootage.Width + 10;

          // Create and load the remove image
          imgRemove := TImage.Create(PropertyPanel);
          imgRemove.Parent := PropertyPanel;
          imgRemove.Proportional := True;
          imgRemove.Width := 37;
          imgRemove.Height := 37;
          imgRemove.Picture.LoadFromFile('Images\Other\remove.png');
          imgRemove.Top := LblPrice.Top;
          imgRemove.Left := ImgProperty.Left + ImgProperty.Width -
            imgRemove.Width;
          imgRemove.OnMouseEnter := hover;
          imgRemove.OnMouseLeave := hoverLeave;
          imgRemove.OnClick := removeProperty;
          imgRemove.ShowHint := True;
          imgRemove.Hint := 'Remove Property';
        end;
        //
        srcLoft.tblListing.Next;
      end;

    end;
    srcLoft.tblSavedListings.Next;
  end;
  if ScrollBox1.ControlCount = 0 then
  begin
    ShowMessage('You have no saved listings');

  end;
end;

procedure TSaved.openDetails(Sender: TObject);
begin
  DetailLID := (Sender as TImage).Parent.Name;
  // logging
  if bLoggedin = True then
  begin
    Loft.LogUserAction('Removed listing: ' + srcLoft.tblSavedListings['UID']);
  end;
  Saved.Close;
  Details.ShowModal;
end;

procedure TSaved.removeProperty(Sender: TObject);
var
  i: integer;
  input: integer;
begin
  input := MessageDlg('Are you sure you want to remove this property?',
    mtConfirmation, [mbYes, mbNo], 0);

  if input = mrYes then
  begin
    srcLoft.tblSavedListings.First;
    for i := 1 to srcLoft.tblSavedListings.RecordCount do
    begin
      if (srcLoft.tblSavedListings['UID'] = UID) and
        (srcLoft.tblSavedListings['LID'] = (Sender as TImage).Parent.Name) then
      begin
        srcLoft.tblSavedListings.Delete;
      end;
      srcLoft.tblSavedListings.Next;
    end;
    ShowMessage('Property Removed');
    // logging
    if bLoggedin = True then
    begin
      Loft.LogUserAction('Removed listing: ' + srcLoft.tblSavedListings['UID']);
    end;
    loadSavedListings;
  end
  else if input = mrNo then
  begin
    ShowMessage('Action cancelled');
  end;
end;

procedure TSaved.setHeader;
begin
  // positioning elements  via code for responsive design
  // Header elements
  pnlHead.Width := formWidth;
  imgOutline.Width := formWidth;
  imgOutline.Align := alTop;
  imgOutline.Picture.LoadFromFile('Images/Header/headbar.png');
  imgOutline.Stretch := True;
  imgOutline.Proportional := false;
  imgProfile.Top := imgLogo.Top + 3;
  imgProfile.Left := btnSignup.Left + 50;
  imgBookmark.Top := imgProfile.Top;
  imgBookmark.Left := imgProfile.Left - imgBookmark.Width - 20;
  imgHome.Top := imgProfile.Top;
  imgHome.Left := imgBookmark.Left - imgHome.Width - 20;
  imgHelp.Top := imgProfile.Top;
  imgHelp.Left := imgHome.Left - imgHelp.Width - 20;
  //
  // Ensure the image is not wider than the parent
  if imgHeader.Width > imgHeader.Parent.Width then
    imgHeader.Width := imgHeader.Parent.Width;

end;

end.
