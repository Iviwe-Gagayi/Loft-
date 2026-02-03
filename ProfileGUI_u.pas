unit ProfileGUI_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, AdvPanel,
  Vcl.Imaging.pngimage, Vcl.MPlayer, Vcl.OleCtrls, WMPLib_TLB;

type
  TProfile = class(TForm)
    pnlHead: TPanel;
    imgOutline: TImage;
    btnSignup: TImage;
    imgLogo: TImage;
    imgProfile: TImage;
    imgBookmark: TImage;
    imgHome: TImage;
    imgHeader: TImage;
    pnlDisplay: TPanel;
    player: TWindowsMediaPlayer;
    imgHelp: TImage;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure imgBookmarkClick(Sender: TObject);
    procedure imgHomeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure imgProfileClick(Sender: TObject);
    procedure hover(Sender: TObject);
    procedure hoverleave(Sender: TObject);

  private
    { Private declarations }
    procedure setHeader;
  public
    { Public declarations }
  end;

var
  Profile: TProfile;
  formWidth: integer;

implementation

uses
  dmLoft_u, LoftGUI_u, Saved_ListingGUI_u, DetailsGUI_u, HelpGUI_u;
{$R *.dfm}
{ TProfile }

procedure TProfile.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  player.close;
end;

procedure TProfile.FormCreate(Sender: TObject);
begin
  formWidth := clientWidth;
  setHeader;

end;

procedure TProfile.FormResize(Sender: TObject);
begin
  imgHeader.Left := (clientWidth - imgHeader.Width) div 2;

end;

procedure TProfile.FormShow(Sender: TObject);
begin
  // media player
  player.Controls.play;

  //
end;

procedure TProfile.hover(Sender: TObject);
begin

  (Sender as TImage).Parent.Cursor := crHandPoint;

end;

procedure TProfile.hoverleave(Sender: TObject);
begin
  (Sender as TImage).Parent.Cursor := crDefault;
end;

procedure TProfile.imgBookmarkClick(Sender: TObject);
begin
  Loft.LogUserAction('Closed Property Details');
  Loft.LogUserAction('Viewed saved listings');
  Saved.ShowModal;
  Profile.close;
end;

procedure TProfile.imgHomeClick(Sender: TObject);
begin
  Loft.LogUserAction('Closed Help page');
  Profile.close;
end;

procedure TProfile.imgProfileClick(Sender: TObject);
begin
  Loft.LogUserAction('Closed Help page');
  Loft.LogUserAction('Viewed Profile page');
  Help.Show;
  Profile.close;
end;

procedure TProfile.setHeader;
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
