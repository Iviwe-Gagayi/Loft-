program Loft_p;

uses
  Vcl.Forms,
  LoftGUI_u in 'LoftGUI_u.pas' {Loft},
  DetailsGUI_u in 'DetailsGUI_u.pas' {Details},
  Saved_ListingGUI_u in 'Saved_ListingGUI_u.pas' {Saved},
  ProfileGUI_u in 'ProfileGUI_u.pas' {Profile},
  dmLoft_u in 'dmLoft_u.pas' {srcLoft: TDataModule},
  MapGUI_u in 'MapGUI_u.pas' {Map},
  Vcl.Themes,
  Vcl.Styles,
  clsCalc_u in 'clsCalc_u.pas',
  HelpGUI_u in 'HelpGUI_u.pas' {Help};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TLoft, Loft);
  Application.CreateForm(TProfile, Profile);
  Application.CreateForm(TDetails, Details);
  Application.CreateForm(TSaved, Saved);
  Application.CreateForm(TsrcLoft, srcLoft);
  Application.CreateForm(TMap, Map);
  Application.CreateForm(THelp, Help);
  Application.Run;
end.
