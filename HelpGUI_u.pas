unit HelpGUI_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.pngimage, Vcl.ExtCtrls,
  AdvPanel, Vcl.StdCtrls, System.Character;

type
  THelp = class(TForm)
    pnlHead: TPanel;
    imgOutline: TImage;
    btnSignup: TImage;
    imgLogo: TImage;
    imgProfile: TImage;
    imgBookmark: TImage;
    imgHome: TImage;
    imgHelp: TImage;
    imgHeader: TImage;
    pnlBackground: TAdvPanel;
    pnlProfile: TAdvPanel;
    lblName: TLabel;
    lblSurname: TLabel;
    lblPassword: TLabel;
    lblPhone: TLabel;
    edtName: TEdit;
    edtSurname: TEdit;
    edtPass: TEdit;
    edtPhone: TEdit;
    btnNameSave: TImage;
    btnSurnameSave: TImage;
    btnPassSave: TImage;
    btnPhoneSave: TImage;
    edtID: TEdit;
    lblID: TLabel;
    btnDelete: TImage;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure imgHomeClick(Sender: TObject);
    procedure imgHelpClick(Sender: TObject);
    procedure imgBookmarkClick(Sender: TObject);
    procedure edtNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtSurnameKeyPress(Sender: TObject; var Key: Char);
    procedure btnNameSaveClick(Sender: TObject);
    procedure btnSurnameSaveClick(Sender: TObject);
    procedure btnPhoneSaveClick(Sender: TObject);
    procedure btnPassSaveClick(Sender: TObject);
    procedure hoverleave(Sender: TObject);
    procedure hover(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure FormShow(Sender: TObject);

  private
    { Private declarations }
    procedure setHeader;
    procedure imgBookmarkMouseEnter(Sender: TObject);
  public
    { Public declarations }
  end;

var
  Help: THelp;
  formWidth: integer;
  admin: boolean;

implementation

uses
  dmLoft_u, LoftGUI_u, Saved_ListingGUI_u, DetailsGUI_u, ProfileGUI_u;
{$R *.dfm}
{ THelp }

procedure THelp.btnDeleteClick(Sender: TObject);
var
  i: integer;
  found: boolean;
begin

  if length(edtID.Text) = 0 then
  begin
    ShowMessage('No user id entered');
  end
  else
  begin

    found := false;
    if admin = true then
    begin
      // Deleting the user id
      srcLoft.tblUser.First;
      for i := 1 to srcLoft.tblUser.RecordCount do
      begin
        if srcLoft.tblUser['UID'] = edtID.Text then
        begin
          found := true;
          // Show confirmation dialog
          if MessageDlg('Are you sure you want to delete this account?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes then
          begin
            srcLoft.tblUser.edit;
            srcLoft.tblUser['Email'] := '';
            ShowMessage('Account deleted successfully');
          end;
          break
        end;
        srcLoft.tblUser.Next;
      end;
    end;
    if found = false then
    begin
      ShowMessage('Account not found');
    end;
  end;
end;

procedure THelp.btnNameSaveClick(Sender: TObject);
var
  i: integer;
begin
  if length(edtName.Text) = 0 then
  begin
    ShowMessage('No changes made.');
  end
  else
  begin
    // Changing name
    srcLoft.tblUser.First;
    for i := 1 to srcLoft.tblUser.RecordCount do
    begin
      if srcLoft.tblUser['UID'] = UID then
      begin
        srcLoft.tblUser.edit;
        srcLoft.tblUser['UName'] := edtName.Text;
      end;

      srcLoft.tblUser.Next;
    end;
    ShowMessage('Name changed to ' + edtName.Text);
  end;
end;

procedure THelp.btnPassSaveClick(Sender: TObject);
var
  HasUpper, HasLower, HasSpecial: boolean;
  i: integer;
  result: boolean;
begin
  result := false;
  // Initialize flags
  HasUpper := false;
  HasLower := false;
  HasSpecial := false;

  // Check length requirement
  if length(edtPass.Text) < 8 then
  begin
    ShowMessage('edtPass.texts must have a minimum of' + #13 + ' 8 characters');
    exit;
  end;

  // Check for uppercase, lowercase, and special characters
  for i := 1 to length(edtPass.Text) do
  begin
    if edtPass.Text[i].IsUpper then
    begin
      HasUpper := true
    end;
    if HasUpper = false then
    begin
      ShowMessage('edtPass.texts must have atleast 1 uppercase character');
      exit
    end;
  end;

  for i := 1 to length(edtPass.Text) do
  begin
    if edtPass.Text[i].IsLower then
    begin
      HasLower := true
    end;
  end;
  if HasLower = false then
  begin
    ShowMessage('edtPass.texts must have atleast 1 lowercase character');
    exit
  end;

  for i := 1 to length(edtPass.Text) do
  begin
    if (not edtPass.Text[i].IsDigit) and (not edtPass.Text[i].isletter) then
    begin
      HasSpecial := true;
    end;
  end;
  if HasSpecial = false then
  begin
    ShowMessage('edtPass.texts must have atleast 1 special character');
    exit
  end;

  // Return true if all conditions are met.
  if (HasUpper = true) AND (HasLower = true) and (HasSpecial = true) then
  begin
    // Changing Password
    srcLoft.tblUser.First;
    for i := 1 to srcLoft.tblUser.RecordCount do
    begin
      if srcLoft.tblUser['UID'] = UID then
      begin
        srcLoft.tblUser.edit;
        srcLoft.tblUser['Password'] := edtPass.Text;
      end;

      srcLoft.tblUser.Next;
    end;
    ShowMessage('Password Saved');
  end;

end;

procedure THelp.btnPhoneSaveClick(Sender: TObject);
var
  i: integer;
begin
  if length(edtPhone.Text) = 0 then
  begin
    ShowMessage('No changes made.');
  end
  else if length(edtPhone.Text) <> 10 then
  begin
    ShowMessage('Phone Number must be 10 characters.');
  end
  else
  begin
    // Changing Phone
    srcLoft.tblUser.First;
    for i := 1 to srcLoft.tblUser.RecordCount do
    begin
      if srcLoft.tblUser['UID'] = UID then
      begin
        srcLoft.tblUser.edit;
        srcLoft.tblUser['Phone'] := edtPhone.Text;
      end;

      srcLoft.tblUser.Next;
    end;
    ShowMessage('Phone changed to ' + edtPhone.Text);
  end;
end;

procedure THelp.btnSurnameSaveClick(Sender: TObject);
var
  i: integer;
begin
  if length(edtSurname.Text) = 0 then
  begin
    ShowMessage('No changes made.');
  end
  else
  begin
    // Changing name
    srcLoft.tblUser.First;
    for i := 1 to srcLoft.tblUser.RecordCount do
    begin
      if srcLoft.tblUser['UID'] = UID then
      begin
        srcLoft.tblUser.edit;
        srcLoft.tblUser['USurname'] := edtSurname.Text;
      end;

      srcLoft.tblUser.Next;
    end;
    ShowMessage('Surname changed to ' + edtSurname.Text);
  end;
end;

procedure THelp.edtNameKeyPress(Sender: TObject; var Key: Char);
begin
  // Check if the key pressed is not a letter
  if not(Key in ['a' .. 'z', 'A' .. 'Z', #8, #32]) then
  begin
    // If it's not a letter, discard the key press
    Key := #0;
  end;
end;

procedure THelp.edtSurnameKeyPress(Sender: TObject; var Key: Char);
begin
  // Check if the key pressed is not a letter
  if not(Key in ['a' .. 'z', 'A' .. 'Z', #8, #32]) then
  begin
    // If it's not a letter, discard the key press
    Key := #0;
  end;
end;

procedure THelp.FormCreate(Sender: TObject);

begin
  formWidth := clientWidth;
  setHeader;

end;

procedure THelp.FormResize(Sender: TObject);
begin
  pnlProfile.Left := (clientWidth - pnlProfile.Width) div 2;
end;

procedure THelp.FormShow(Sender: TObject);
var
  i: integer;
begin
  admin := false;

  // Checking if the user is an admin and if yes then make the
  // relevant components visible
  srcLoft.tblUser.First;
  for i := 1 to srcLoft.tblUser.RecordCount do
  begin
    ShowMessage(UID);
    if srcLoft.tblUser['UID'] = UID then
    begin
      if srcLoft.tblUser['Email'] = 'test@gmail.com' then
      begin
        admin := true;
        break
      end;
    end;
    srcLoft.tblUser.Next;
  end;

  /// ////////////
  if admin = true then
  begin
    edtID.Visible := true;
    lblID.Visible := true;
    btnDelete.Visible := true;
  end;
end;

procedure THelp.hover(Sender: TObject);
begin

  (Sender as TImage).Parent.Cursor := crHandPoint;

end;

procedure THelp.hoverleave(Sender: TObject);
begin

  (Sender as TImage).Parent.Cursor := crDefault;

end;

procedure THelp.imgBookmarkClick(Sender: TObject);
begin
  Loft.LogUserAction('Closed Profile page');
  Loft.LogUserAction('Viewed Saved Listing page');
  Saved.Showmodal;
  Help.close;
end;

procedure THelp.imgBookmarkMouseEnter(Sender: TObject);
begin

end;

procedure THelp.imgHelpClick(Sender: TObject);
begin
  Loft.LogUserAction('Closed Profile page');
  Loft.LogUserAction('Viewed Help page');
  Profile.Showmodal;
  Help.close;
end;

procedure THelp.imgHomeClick(Sender: TObject);
begin
  Loft.LogUserAction('Closed Profile page');
  Help.close;
end;

procedure THelp.setHeader;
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
  //
  // Ensure the image is not wider than the parent
  if imgHeader.Width > imgHeader.Parent.Width then
    imgHeader.Width := imgHeader.Parent.Width
end;

end.
