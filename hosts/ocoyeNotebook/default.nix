{ ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];
  services.tlp.enable = true;
  services.power-profiles-daemon.enable = false;
  networking.hostName = "ocoyeNotebook";
}
