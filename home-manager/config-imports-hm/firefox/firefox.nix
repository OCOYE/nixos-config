{ config, pkgs, pkgs-unstable, ... }:

{

  imports = [
    ./ExtensionsManager.nix
    ./SearchEngines.nix
  ];

  programs.firefox = {
    enable = true;
    package = pkgs-unstable.firefox;
    
    policies = {
      DisableTelemetry = true;
      AutofillAddressEnabled = false;
      AutofillCreditCardEnabled = false;
      PromptForDownloadLocation = true;
      PasswordManagerEnabled = false;

      GenerativeAI = {
        Enabled = false;
        Chatbot = false;
        LinkPreviews = false;
        TabGroups = false;
        Locked = true;
      };

      EnableTrackingProtection = {
        Value = true;
        Category = "strict";
        BaselineExceptions = true;
        ConvenienceExceptions = true;
      };

      SearchEngines = {
        Default = "Ecosia";
        Add = [
          {
          Name = "Ecosia";
          URLTemplate = "https://www.ecosia.org/q={searchTerms}";
          IconURL = "https://www.ecosia.org/favicon.ico";
          Alias = "@ecosia";
          }
        ];
      };
    };
  };
}
