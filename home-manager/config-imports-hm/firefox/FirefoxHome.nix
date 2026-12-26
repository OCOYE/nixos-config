{ stylix, ... }:

{
  programs.firefox.policies.FirefoxHome = {
    SponsoredTopSites = false;
    Pocket = false;
    Highlights = false;
    Stories = false;
    Widgets = false;
  };  
}
