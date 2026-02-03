unit DetailsGUI_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.pngimage, Vcl.ExtCtrls,
  AdvPanel, Vcl.StdCtrls, RegularExpressions, math, clsCalc_u;

type
  TDetails = class(TForm)
    pnlHead: TPanel;
    imgOutline: TImage;
    btnSignup: TImage;
    imgLogo: TImage;
    imgProfile: TImage;
    imgBookmark: TImage;
    imgHome: TImage;
    scrollDetail: TScrollBox;
    imgHeader: TImage;
    pnlDetail: TAdvPanel;
    imgHelp: TImage;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure imgHomeClick(Sender: TObject);
    procedure imgBookmarkClick(Sender: TObject);
    procedure btnSendClick(Sender: TObject);
    procedure autoFill(Sender: TObject);
    procedure btnCalculateclick(Sender: TObject);
    procedure loadCalculationstuff;
    procedure scrollDetailMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure imgProfileClick(Sender: TObject);
    procedure hover(Sender: TObject);
    procedure hoverleave(Sender: TObject);
    procedure imgProfileMouseEnter(Sender: TObject);
    procedure imgProfileMouseLeave(Sender: TObject);
    procedure imgBookmarkMouseEnter(Sender: TObject);
    procedure imgBookmarkMouseLeave(Sender: TObject);
    procedure imgHomeMouseLeave(Sender: TObject);
    procedure imgHomeMouseEnter(Sender: TObject);
    procedure imgHelpClick(Sender: TObject);
  private
    { Private declarations }
    procedure setHeader;
    procedure setDetails;
    function calcAVG(Sender: TObject): real;
  public
    { Public declarations }

  end;

var
  Details: TDetails;
  formWidth: Integer;
  edtName, edtEmail, edtPhone, edtMessage: TEdit;
  pnlContact: TAdvPanel;
  imgHome: TImage;
  pnlInfo, pnlDesc: TAdvPanel;
  calc: clsCalc;
  pnlCalc: TAdvPanel;
  lblCalcHeading: TLabel;
  edtPrice: TEdit;
  edtLoanTerm: TEdit;
  edtInterestRate: TEdit;
  edtDeposit: TEdit;
  btnCalculate: TButton;
  lblRant: TLabel;
  pnlRant: TAdvPanel;
  pnlGrid: TAdvPanel;
  ImgArray: array [1 .. 6] of TImage;
  imgSeller: TImage;
  lblSeller: TLabel;
  btnSend, btnAutofill: TButton;
  edtNetMonthlyIncome: TEdit;
  edtGrossMonthlyIncome: TEdit;
  edtMonthlyExpenses: TEdit;
  pnlAveragePrice: TAdvPanel;
  lblAvgPriceHeading, lblAvgPrice: TLabel;

implementation

uses
  dmLoft_u, LoftGUI_u, Saved_ListingGUI_u, ProfileGUI_u, HelpGUI_u;
{$R *.dfm}

procedure TDetails.autoFill(Sender: TObject);
var
  i: Integer;
begin
  if bLoggedin = false then
  begin
    ShowMessage('Autofill requires log in');
  end
  else
  begin
    srcLoft.tblUser.First;
    for i := 1 to srcLoft.tblUser.RecordCount do
    begin
      if srcLoft.tblUser['UID'] = SUID then
      begin
        edtName.Text := srcLoft.tblUser['UName'];
        edtEmail.Text := srcLoft.tblUser['Email'];
        edtPhone.Text := srcLoft.tblUser['Phone'];
        edtMessage.Text := 'Hello there! Im interested in this property!';
      end;
      srcLoft.tblUser.next;
    end;

  end;
end;

procedure TDetails.btnCalculateclick(Sender: TObject);
var
  Price, InterestRate, Deposit: Double;
  LoanTerm: Integer;
  NetMonthlyIncome, GrossMonthlyIncome: Double;
  MonthlyExpenses: Double;
  calc: clsCalc;
begin

  calc := clsCalc.Create(0, 0, 0, 0, 0, 0, 0);

  Price := StrToFloat(edtPrice.Text);
  LoanTerm := StrToInt(edtLoanTerm.Text);
  InterestRate := StrToFloat(edtInterestRate.Text);
  Deposit := StrToFloat(edtDeposit.Text);
  NetMonthlyIncome := StrToFloatDef(edtNetMonthlyIncome.Text, 0);
  GrossMonthlyIncome := StrToFloatDef(edtGrossMonthlyIncome.Text, 0);
  MonthlyExpenses := StrToFloatDef(edtMonthlyExpenses.Text, 0);

  // I know I shouldn't do it like this, but doing it the correct way
  // brings up an access violation error
  calc.FPrice := Price;
  calc.FLoanTerm := LoanTerm;
  calc.FInterestRate := InterestRate;
  calc.FDeposit := Deposit;

  calc.FNetMonthlyIncome := NetMonthlyIncome;
  calc.FGrossMonthlyIncome := GrossMonthlyIncome;
  calc.FMonthlyExpenses := MonthlyExpenses;

  // Check here
  if calc.IsLoanAffordable = false then
  begin
    ShowMessage((Format('The monthly repayment is: R%.2f',
      [calc.CalculateRepayment])) +
      ' You do not qualify and/or cannot afford this loan');

    calc.Free;
  end;
end;

procedure TDetails.btnSendClick(Sender: TObject);
begin
  if (Length(edtEmail.Text) > 0) AND (Length(edtName.Text) > 0) and
    (Length(edtName.Text) > 0) and (Length(edtPhone.Text) > 0) then
  begin
    ShowMessage('sent');
  end
  else
  begin
    ShowMessage('Fill in all fields');
  end;
end;

function TDetails.calcAVG(Sender: TObject): real;
var
  i: Integer;
  counter: Integer;
  total: real;
  area: string;
begin
  counter := 0;
  total := 0;

  srcLoft.tblListing.First;
  for i := 1 to srcLoft.tblListing.RecordCount do
  begin
    if srcLoft.tblListing['LID'] = detailLID then
    begin
      area := srcLoft.tblListing['Surburb'];
      break
    end;
    srcLoft.tblListing.next;
  end;

  srcLoft.tblListing.First;
  for i := 1 to srcLoft.tblListing.RecordCount do
  begin
    if srcLoft.tblListing['Surburb'] = area then
    begin
      total := total + srcLoft.tblListing['Price'];
      inc(counter);
    end;
    srcLoft.tblListing.next;
  end;

  result := (total / counter);
end;

procedure TDetails.FormCreate(Sender: TObject);
begin
  Details.WindowState := wsMaximized;
  formWidth := clientWidth;
  setHeader;
end;

procedure TDetails.FormResize(Sender: TObject);
begin
  imgHeader.Left := (clientWidth - imgHeader.Width) div 2;
  setDetails;
end;

procedure TDetails.hover(Sender: TObject);
begin
  (Sender as TImage).Parent.Cursor := crHandPoint;
end;

procedure TDetails.hoverleave(Sender: TObject);
begin
  (Sender as TImage).Parent.Cursor := crDefault;
end;

procedure TDetails.imgBookmarkClick(Sender: TObject);
begin
  Loft.LogUserAction('Closed Property Details');
  Loft.LogUserAction('Viewed saved listings');
  Saved.ShowModal;
  Details.Close;
end;

procedure TDetails.imgBookmarkMouseEnter(Sender: TObject);
begin
  hover(imgBookmark);
end;

procedure TDetails.imgBookmarkMouseLeave(Sender: TObject);
begin
  hoverleave(imgBookmark);
end;

procedure TDetails.imgHelpClick(Sender: TObject);
begin
  Loft.LogUserAction('Closed Property Details');
  Loft.LogUserAction('Viewed Help Page');
  Profile.ShowModal;
  Details.Close;
end;

procedure TDetails.imgHomeClick(Sender: TObject);
begin
  Loft.LogUserAction('Closed Property Details');
  Loft.LogUserAction('Viewed Home Page');
  Details.Close;
end;

procedure TDetails.imgHomeMouseEnter(Sender: TObject);
begin
  hover(imgHome);
end;

procedure TDetails.imgHomeMouseLeave(Sender: TObject);
begin
  hoverleave(imgHome);
end;

procedure TDetails.imgProfileClick(Sender: TObject);
begin
  Loft.LogUserAction('Closed Property Details');
  Loft.LogUserAction('Viewed Profile Page');
  Help.ShowModal;
  Details.Close;

end;

procedure TDetails.imgProfileMouseEnter(Sender: TObject);
begin
  hover(imgProfile);
end;

procedure TDetails.imgProfileMouseLeave(Sender: TObject);
begin
  hoverleave(imgProfile);
end;

procedure TDetails.loadCalculationstuff;
var
  i, j: Integer;
begin

  // grid panel
  pnlGrid := TAdvPanel.Create(scrollDetail);
  pnlGrid.Parent := scrollDetail;
  pnlGrid.Width := Round(scrollDetail.Width * 0.7);;
  pnlGrid.Height := 400;
  pnlGrid.Top := pnlRant.Top + pnlRant.Height + 10;
  pnlGrid.Left := (scrollDetail.Width - pnlGrid.Width) div 2;
  pnlGrid.Color := clWhite;
  pnlGrid.BorderStyle := bsNone;
  pnlGrid.BorderWidth := 1;
  pnlGrid.BorderShadow := True;
  pnlGrid.BorderColor := $004D91FF;
  pnlGrid.BevelInner := bvNone;
  pnlGrid.BevelOuter := bvNone;

  // grid images
  for j := 1 to 6 do
  begin
    ImgArray[j] := TImage.Create(pnlGrid);
    ImgArray[j].Parent := pnlGrid;
    ImgArray[j].Picture.LoadFromFile
      (Format('Images\Property Interior\%d.jpg', [j]));
    ImgArray[j].Proportional := True;
    ImgArray[j].Width := (pnlGrid.Width div 3) - 10;
    ImgArray[j].Height := (pnlGrid.Height div 2) - 15;
    ImgArray[j].Left := ((j - 1) mod 3) * ImgArray[j].Width +
      (((i - 1) mod 3) * 10) + 10;
    ImgArray[j].Top := ((j - 1) div 3) * ImgArray[j].Height +
      (((j - 1) div 3) * 10) + 10;
  end;

  // panel for  average price
  pnlAveragePrice := TAdvPanel.Create(scrollDetail);
  pnlAveragePrice.Parent := scrollDetail;
  pnlAveragePrice.Width := Round(scrollDetail.Width * 0.7);
  pnlAveragePrice.Height := 200;
  pnlAveragePrice.Top := pnlGrid.Top + pnlGrid.Height + 10;
  pnlAveragePrice.Left := (scrollDetail.Width - pnlAveragePrice.Width) div 2;
  pnlAveragePrice.Color := clWhite;
  pnlAveragePrice.BorderStyle := bsNone;
  pnlAveragePrice.BorderWidth := 1;
  pnlAveragePrice.BorderShadow := True;
  pnlAveragePrice.BorderColor := $004D91FF;
  pnlAveragePrice.BevelInner := bvNone;
  pnlAveragePrice.BevelOuter := bvNone;

  // Heading of avg Price
  lblAvgPriceHeading := TLabel.Create(pnlAveragePrice);
  lblAvgPriceHeading.Parent := pnlAveragePrice;
  lblAvgPriceHeading.Caption := 'Average Price';
  lblAvgPriceHeading.Top := 10;
  lblAvgPriceHeading.Left := 10;
  lblAvgPriceHeading.Font.Size := 20;
  lblAvgPriceHeading.Font.Style := [fsBold];
  lblAvgPriceHeading.Font.Color := $004D91FF;

  // Label of actual price
  lblAvgPrice := TLabel.Create(pnlAveragePrice);
  lblAvgPrice.Parent := pnlAveragePrice;
  lblAvgPrice.Caption := FormatFloat('R#,##', calcAVG(lblAvgPrice));
  lblAvgPrice.Top := lblAvgPriceHeading.Top + lblAvgPriceHeading.Height + 10;
  lblAvgPrice.Left := 10;
  lblAvgPrice.Font.Size := 40;
  lblAvgPrice.Font.Style := [fsBold];
  lblAvgPrice.Font.Color := $004D91FF;

  // Create the contact panel
  pnlContact := TAdvPanel.Create(scrollDetail);
  pnlContact.Parent := scrollDetail;
  pnlContact.Width := Round(scrollDetail.Width * 0.7);
  pnlContact.Height := 400;
  pnlContact.Top := pnlAveragePrice.Top + pnlAveragePrice.Height + 10;
  pnlContact.Left := (scrollDetail.Width - pnlContact.Width) div 2;
  pnlContact.Color := clWhite;
  pnlContact.BorderStyle := bsNone;
  pnlContact.BorderWidth := 1;
  pnlContact.BorderShadow := True;
  pnlContact.BorderColor := $004D91FF;
  pnlContact.BevelInner := bvNone;
  pnlContact.BevelOuter := bvNone;

  // Create and configure edtName
  edtName := TEdit.Create(pnlContact);
  edtName.Parent := pnlContact;
  edtName.Top := 10;
  edtName.Left := 10;
  edtName.Width := Round(pnlContact.Width * 0.5);
  edtName.TextHint := 'Name';
  edtName.Font.Size := 20;

  // Create and configure edtEmail
  edtEmail := TEdit.Create(pnlContact);
  edtEmail.Parent := pnlContact;
  edtEmail.Top := edtName.Top + edtName.Height + 10;
  edtEmail.Left := 10;
  edtEmail.Width := edtName.Width;
  edtEmail.TextHint := 'Email';
  edtEmail.Font.Size := 20;

  // Create and configure edtPhone
  edtPhone := TEdit.Create(pnlContact);
  edtPhone.Parent := pnlContact;
  edtPhone.Top := edtEmail.Top + edtEmail.Height + 10;
  edtPhone.Left := 10;
  edtPhone.Width := edtName.Width;
  edtPhone.TextHint := 'Phone Number';
  edtPhone.Font.Size := 20;
  edtPhone.NumbersOnly := True;

  // Create and configure edtMessage
  edtMessage := TEdit.Create(pnlContact);
  edtMessage.Parent := pnlContact;
  edtMessage.Top := edtPhone.Top + edtPhone.Height + 10;
  edtMessage.Left := 10;
  edtMessage.Width := edtName.Width;
  edtMessage.Height := 300;
  edtMessage.Font.Height := 200;
  edtMessage.TextHint := 'Message';
  edtMessage.Font.Size := 10;

  // imgSeller
  imgSeller := TImage.Create(pnlContact);
  imgSeller.Parent := pnlContact;
  imgSeller.Picture.LoadFromFile('Images\Other\seller.jpg');
  imgSeller.Width := 290;
  imgSeller.Height := 300;
  imgSeller.Left := ((pnlContact.Width + edtName.Width) -
    imgSeller.Width) div 2;
  imgSeller.Top := 10;
  imgSeller.Stretch := True;

  // lblSeller
  lblSeller := TLabel.Create(pnlContact);
  lblSeller.Parent := pnlContact;
  lblSeller.Caption := 'Stacy Newbury';
  lblSeller.Top := imgSeller.Top + imgSeller.Height + 5;
  lblSeller.Left := imgSeller.Left +
    ((imgSeller.Width - lblSeller.Width) div 2);
  lblSeller.Font.Size := 15;
  lblSeller.Font.Style := [fsBold];

  // btnSend
  btnSend := TButton.Create(pnlContact);
  btnSend.Parent := pnlContact;
  btnSend.Caption := 'Send';
  btnSend.Top := lblSeller.Top;
  btnSend.Left := 10;
  btnSend.OnClick := btnSendClick;

  // btnAutofill
  btnAutofill := TButton.Create(pnlContact);
  btnAutofill.Parent := pnlContact;
  btnAutofill.Caption := 'Autofill';
  btnAutofill.Top := btnSend.Top;
  btnAutofill.Left := btnSend.Left + btnSend.Width + 10;
  btnAutofill.OnClick := autoFill;

  // Create the calculation panel
  pnlCalc := TAdvPanel.Create(scrollDetail);
  pnlCalc.Parent := scrollDetail;
  pnlCalc.Width := Round(scrollDetail.Width * 0.7);;
  pnlCalc.Top := pnlContact.Top + pnlContact.Height + 10;
  pnlCalc.Left := (scrollDetail.Width - pnlCalc.Width) div 2;
  pnlCalc.Color := clWhite;
  pnlCalc.BorderStyle := bsNone;
  pnlCalc.BorderWidth := 1;
  pnlCalc.BorderShadow := True;
  pnlCalc.BorderColor := $004D91FF;
  pnlCalc.BevelInner := bvNone;
  pnlCalc.BevelOuter := bvNone;
  pnlCalc.Height := 400;

  // Create the label for calculation heading
  lblCalcHeading := TLabel.Create(pnlCalc);
  lblCalcHeading.Parent := pnlCalc;
  lblCalcHeading.Caption := 'Bond Repayment Calculation';
  lblCalcHeading.Top := 10;
  lblCalcHeading.Left := 10;
  lblCalcHeading.Font.Size := 30;
  lblCalcHeading.Font.Style := [fsBold];
  lblCalcHeading.Font.Color := $004D91FF;

  // Create and configure edtPrice
  edtPrice := TEdit.Create(pnlCalc);
  edtPrice.Parent := pnlCalc;
  edtPrice.Top := lblCalcHeading.Top + lblCalcHeading.Height + 10;
  edtPrice.Left := 10;
  edtPrice.Width := Round(pnlCalc.Width * 0.5);
  edtPrice.TextHint := 'Property Price';
  edtPrice.Font.Size := 20;

  // Create and configure edtLoanTerm
  edtLoanTerm := TEdit.Create(pnlCalc);
  edtLoanTerm.Parent := pnlCalc;
  edtLoanTerm.Top := edtPrice.Top + edtPrice.Height + 10;
  edtLoanTerm.Left := 10;
  edtLoanTerm.Width := edtPrice.Width;
  edtLoanTerm.TextHint := 'Loan Term (years)';
  edtLoanTerm.Font.Size := 20;
  edtLoanTerm.NumbersOnly := True;

  // Create and configure edtInterestRate
  edtInterestRate := TEdit.Create(pnlCalc);
  edtInterestRate.Parent := pnlCalc;
  edtInterestRate.Top := edtLoanTerm.Top + edtLoanTerm.Height + 10;
  edtInterestRate.Left := 10;
  edtInterestRate.Width := edtPrice.Width;
  edtInterestRate.TextHint := 'Interest Rate (%)';
  edtInterestRate.Font.Size := 20;
  edtInterestRate.NumbersOnly := True;

  // Create and configure edtDeposit
  edtDeposit := TEdit.Create(pnlCalc);
  edtDeposit.Parent := pnlCalc;
  edtDeposit.Top := edtInterestRate.Top + edtInterestRate.Height + 10;
  edtDeposit.Left := 10;
  edtDeposit.Width := edtPrice.Width;
  edtDeposit.TextHint := 'Deposit Amount';
  edtDeposit.Font.Size := 20;

  // Create and configure edtNetMonthlyIncome
  edtNetMonthlyIncome := TEdit.Create(pnlCalc);
  edtNetMonthlyIncome.Parent := pnlCalc;
  edtNetMonthlyIncome.Top := edtDeposit.Top + edtDeposit.Height + 10;
  edtNetMonthlyIncome.Left := 10;
  edtNetMonthlyIncome.Width := edtPrice.Width;
  edtNetMonthlyIncome.TextHint := 'Net Monthly Income';
  edtNetMonthlyIncome.Font.Size := 20;

  // Create and configure edtGrossMonthlyIncome
  edtGrossMonthlyIncome := TEdit.Create(pnlCalc);
  edtGrossMonthlyIncome.Parent := pnlCalc;
  edtGrossMonthlyIncome.Top := edtNetMonthlyIncome.Top +
    edtNetMonthlyIncome.Height + 10;
  edtGrossMonthlyIncome.Left := 10;
  edtGrossMonthlyIncome.Width := edtPrice.Width;
  edtGrossMonthlyIncome.TextHint := 'Gross Monthly Income';
  edtGrossMonthlyIncome.Font.Size := 20;

  // Create and configure edtMonthlyExpenses
  edtMonthlyExpenses := TEdit.Create(pnlCalc);
  edtMonthlyExpenses.Parent := pnlCalc;
  edtMonthlyExpenses.Top := edtGrossMonthlyIncome.Top +
    edtGrossMonthlyIncome.Height + 10;
  edtMonthlyExpenses.Left := 10;
  edtMonthlyExpenses.Width := edtPrice.Width;
  edtMonthlyExpenses.TextHint := 'Monthly Expenses';
  edtMonthlyExpenses.Font.Size := 20;

  // Create the calculate button
  btnCalculate := TButton.Create(pnlCalc);
  btnCalculate.Parent := pnlCalc;
  btnCalculate.Caption := 'Calculate';
  btnCalculate.Top := 70;
  btnCalculate.Width := 200;
  btnCalculate.Height := 200;
  btnCalculate.OnClick := btnCalculateclick;
  btnCalculate.Anchors := [akRight, akTop];
  btnCalculate.Left := lblCalcHeading.Left + lblCalcHeading.Width + 30;
end;

procedure TDetails.scrollDetailMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
var
  i: Integer;

begin

end;

procedure TDetails.setDetails;
var
  lblPrice: TLabel;
  i, j: Integer;
  ImgBeds, ImgBaths, ImgCars, ImgSqFootage: TImage;
  LblBeds, LblBaths, LblCars, LblSqFootage: TLabel;
  lblDesc, lblAddress: TLabel;
  ctrl: TControl;
begin
  // Free existing controls on pnlDetail
  for i := scrollDetail.ControlCount - 1 downto 0 do
  begin
    ctrl := scrollDetail.Controls[i];
    ctrl.Free;
  end;

  srcLoft.tblListing.Open;
  srcLoft.tblListing.First;
  for i := 1 to srcLoft.tblListing.RecordCount do
  begin
    if srcLoft.tblListing['LID'] = detailLID then
    begin

      // Home Image
      imgHome := TImage.Create(scrollDetail);
      imgHome.Parent := scrollDetail;
      imgHome.Visible := True;
      imgHome.Stretch := True;
      imgHome.Align := alNone;
      imgHome.Width := Round(scrollDetail.Width * 0.7);
      imgHome.Height := Round(scrollDetail.Height * 0.7);
      imgHome.Top := 5;
      imgHome.Picture.LoadFromFile(srcLoft.tblListing['Image']);
      imgHome.Left := (scrollDetail.Width - imgHome.Width) div 2;
      imgHome.BringToFront;
      // Panel with info
      pnlInfo := TAdvPanel.Create(scrollDetail);
      pnlInfo.Parent := scrollDetail;
      pnlInfo.Width := imgHome.Width;
      pnlInfo.Height := Round(scrollDetail.Width * 0.1);
      pnlInfo.Top := imgHome.Top + imgHome.Height + 10;
      pnlInfo.Left := (scrollDetail.Width - pnlInfo.Width) div 2;
      pnlInfo.Color := clWhite;
      pnlInfo.BorderStyle := bsNone;
      pnlInfo.BorderWidth := 1;
      pnlInfo.BorderShadow := True;
      pnlInfo.BorderColor := $004D91FF;
      pnlInfo.BevelInner := bvNone;
      pnlInfo.BevelOuter := bvNone;

      // Create the price label
      lblPrice := TLabel.Create(pnlInfo);
      lblPrice.Parent := pnlInfo;
      lblPrice.Caption := FormatFloat('R#,##', srcLoft.tblListing['Price']);
      lblPrice.Top := 5;
      lblPrice.Left := 10;
      lblPrice.Font.Size := 35;
      lblPrice.Font.Color := $004D91FF;
      lblPrice.Font.Style := [fsBold];

      // Create and load the beds image
      ImgBeds := TImage.Create(pnlInfo);
      ImgBeds.Parent := pnlInfo;
      ImgBeds.Proportional := True;
      ImgBeds.Width := 37;
      ImgBeds.Height := 37;
      ImgBeds.Picture.LoadFromFile('Images\Property Icons\bed.png');
      ImgBeds.Top := lblPrice.Top + lblPrice.Height + 20;
      ImgBeds.Left := 10; // Start positioning from the left of pnlInfo

      // Create label for beds
      LblBeds := TLabel.Create(pnlInfo);
      LblBeds.Parent := pnlInfo;
      LblBeds.Caption := srcLoft.tblListing['Bedrooms'];
      LblBeds.Top := ImgBeds.Top;
      LblBeds.Font.Size := 20;
      LblBeds.Left := ImgBeds.Left + ImgBeds.Width + 10;

      // Create and load the baths image
      ImgBaths := TImage.Create(pnlInfo);
      ImgBaths.Parent := pnlInfo;
      ImgBaths.Proportional := True;
      ImgBaths.Width := 37;
      ImgBaths.Height := 37;
      ImgBaths.Picture.LoadFromFile('Images\Property Icons\bathtub.png');
      ImgBaths.Top := ImgBeds.Top;
      ImgBaths.Left := LblBeds.Left + LblBeds.Width + 20;
      // Space between images

      // Create label for baths
      LblBaths := TLabel.Create(pnlInfo);
      LblBaths.Parent := pnlInfo;
      LblBaths.Caption := srcLoft.tblListing['Bathrooms'];
      LblBaths.Top := ImgBaths.Top;
      LblBaths.Font.Size := 20;
      LblBaths.Left := ImgBaths.Left + ImgBaths.Width + 10;

      // Create and load the cars image
      ImgCars := TImage.Create(pnlInfo);
      ImgCars.Parent := pnlInfo;
      ImgCars.Proportional := True;
      ImgCars.Width := 37;
      ImgCars.Height := 37;
      ImgCars.Picture.LoadFromFile('Images\Property Icons\car.png');
      ImgCars.Top := ImgBeds.Top;
      ImgCars.Left := LblBaths.Left + LblBaths.Width + 20;
      // Space between images

      // Create label for cars
      LblCars := TLabel.Create(pnlInfo);
      LblCars.Parent := pnlInfo;
      LblCars.Caption := srcLoft.tblListing['Garage'];
      LblCars.Top := ImgCars.Top;
      LblCars.Font.Size := 20;
      LblCars.Left := ImgCars.Left + ImgCars.Width + 10;

      // Create and load the sqFootage image
      ImgSqFootage := TImage.Create(pnlInfo);
      ImgSqFootage.Parent := pnlInfo;
      ImgSqFootage.Proportional := True;
      ImgSqFootage.Width := 37;
      ImgSqFootage.Height := 37;
      ImgSqFootage.Picture.LoadFromFile('Images\Property Icons\area.png');
      ImgSqFootage.Top := ImgBeds.Top;
      ImgSqFootage.Left := LblCars.Left + LblCars.Width + 20;
      // Space between images

      // Create label for sqFootage
      LblSqFootage := TLabel.Create(pnlInfo);
      LblSqFootage.Parent := pnlInfo;
      LblSqFootage.Caption := srcLoft.tblListing['SqFoot'];
      LblSqFootage.Top := ImgSqFootage.Top;
      LblSqFootage.Font.Size := 20;
      LblSqFootage.Left := ImgSqFootage.Left + ImgSqFootage.Width + 10;
      // Label for address
      lblAddress := TLabel.Create(pnlInfo);
      lblAddress.Parent := pnlInfo;
      lblAddress.Caption := srcLoft.tblListing['City'] + ', ' +
        srcLoft.tblListing['Surburb'];
      lblAddress.Top := 5;
      lblAddress.Font.Size := 15;
      lblAddress.Left := pnlInfo.Width - lblAddress.Width - 20;
      lblAddress.Font.Color := clGray;
      // Panel with description
      pnlDesc := TAdvPanel.Create(scrollDetail);
      pnlDesc.Parent := scrollDetail;
      pnlDesc.Width := imgHome.Width;
      pnlDesc.Height := Round(scrollDetail.Width * 0.06);
      pnlDesc.Top := pnlInfo.Top + pnlInfo.Height + 10;
      pnlDesc.Left := (scrollDetail.Width - pnlDesc.Width) div 2;
      pnlDesc.Color := clWhite;
      pnlDesc.BorderStyle := bsNone;
      pnlDesc.BorderWidth := 1;
      pnlDesc.BorderShadow := True;
      pnlDesc.BorderColor := $004D91FF;
      pnlDesc.BevelInner := bvNone;
      pnlDesc.BevelOuter := bvNone;
      // Description label
      lblDesc := TLabel.Create(pnlDesc);
      lblDesc.Parent := pnlDesc;
      lblDesc.Caption := srcLoft.tblListing['Description'];
      lblDesc.Top := 15;
      lblDesc.Font.Size := 20;
      lblDesc.Font.Style := [fsBold];
      lblDesc.Left := 10;
      lblDesc.WordWrap := True;
      // rant panel
      pnlRant := TAdvPanel.Create(scrollDetail);
      pnlRant.Parent := scrollDetail;
      pnlRant.Width := imgHome.Width;
      pnlRant.Top := pnlDesc.Top + pnlDesc.Height + 10;
      pnlRant.Left := (scrollDetail.Width - pnlRant.Width) div 2;
      pnlRant.Color := clWhite;
      pnlRant.BorderStyle := bsNone;
      pnlRant.BorderWidth := 1;
      pnlRant.BorderShadow := True;
      pnlRant.BorderColor := $004D91FF;
      pnlRant.BevelInner := bvNone;
      pnlRant.BevelOuter := bvNone;
      // rant label
      lblRant := TLabel.Create(pnlRant);
      lblRant.Parent := pnlRant;
      lblRant.Top := 5;
      lblRant.Font.Size := 13;
      lblRant.Left := 10;
      lblRant.WordWrap := True;
      lblRant.autosize := True;
      lblRant.Width := imgHome.Width - 17;
      pnlRant.Height := 580;
      lblRant.Caption :=
        'As you walk through the double volume spacious entrance hall you are enticed to explore further moving into the open plan lounge and dining area that seamlessly flows into the perfect braai room with a covered gas and wood braai. American Shutters open into the garden and pool area allowing unobstructed views of the mature established private garden ensuring peaceful visits with family and friends for blissful relaxation cocooned wind-free area.'
        + 'Central to the living areas lies the well-appointed kitchen with granite tops and gas hob / electric oven, ample cupboards adjacent in the scullery and separate laundry room - designed to allow views across the living rooms and pool area.Upstairs adjacent to the entrance is a spacious open plan area with doors opening onto the balcony with beautiful view and a cosy fireplace, make this a perfect entertainment room that could be an entertainment room, large office or bedroom with its own bathroom – endless possibilities.'
        + 'Downstairs three double bedrooms with two bathrooms ensures comfortable family living, central to this is a spacious pajama lounge with a fireplace and study nook for cosy and intimate living A well-appointed linen cum storage room is a plus for all those extra items to be stored out of sight. The spacious master suite with ample cupboards and own full bathroom leads into the secluded garden/pool areas through double doors. The higher ceilings, wider passages and double doors give a sense of opulence and elegance adding to the charm of this home. Direct access to the tiled three car garage, carport, and visitors parking. With its own entrance easy access to the staff quarters, complete with a private bathroom, ensures convenience and privacy.'
        + 'Bonus features: Security including alarm system, security gates and burglar bars'
        + #13 +

        'Fireplaces' + #13 +

        'Air-conditioning' + #13 +

        'High-speed fibre connectivity' + #13 +

        'Heated Pool' + #13 +

        '…. and more to guarantee comfort and peace of mind' + #13 +

        'Within close proximity to excellent schools, shopping centre, medical institutions, easy access to main routes, yet in a quiet serene environment.'
        +

        'Do not miss your chance to experience the luxury of Belvedere Estate living - call Amanda today for a private viewing and start your journey to your dream home.';

      loadCalculationstuff;

      exit
    end;
    srcLoft.tblListing.next;
  end;
end;

procedure TDetails.setHeader;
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
