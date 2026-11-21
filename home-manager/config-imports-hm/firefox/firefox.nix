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
    };
  };
}
