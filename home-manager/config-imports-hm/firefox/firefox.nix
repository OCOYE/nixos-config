{ config, pkgs, pkgs-unstable, ... }:

{

  imports = [
    ./ExtensionsManager.nix
    ./SearchEngines.nix
    ./AIControls.nix
    ./FirefoxHome.nix
    ./DNSoverHTTPS.nix
  ];

  programs.firefox = {
    enable = true;
    package = pkgs-unstable.firefox;

    profiles.default = {
      path = "qnitifrq.default";
    };
    
    policies = {
      DisableTelemetry = true;
      DisableFirefoxAccounts = true;
      DisableAccounts = true;
      DisableFormHistory = true;
      HardwareAcceleration = true;
      HttpsOnlyMode = "disallowed";
      SkipTermsOfUse = true;
      ClearOnShutdown = false;
      AutofillAddressEnabled = false;
      AutofillCreditCardEnabled = false;
      PromptForDownloadLocation = true;
      SearchSuggestEnabled = false;
      PasswordManagerEnabled = false;
    };
  };

  stylix.targets.firefox = {
    enable = true;
    profileNames = [ "default" ];
  };
}
