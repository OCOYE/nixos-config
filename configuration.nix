{ config, lib, pkgs, inputs, pkgs-unstable, myuser, myhostname, stylix, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix # HARDWARE
      ./config-imports/flatpak.nix # flatpak-nix and flatpaks
      ./config-imports/printer_EPSONL3150.nix # Configuration to my EpsonL3150 works
      ./config-imports/sound.nix # To sound works (pipewire)
      ./config-imports/fonts.nix # Fonts to my system
      ./config-imports/greetd_and_tuigreet.nix # Login system TUI (greetd + tuigreet)
      ./config-imports/virt-manager.nix # virtual machine
      ./config-imports/hardware-graphics.nix # hardware graphics
    ];

  # ====================
  #      BootLoader
  # ====================
  boot.kernelPackages = pkgs.linuxPackages_latest; # Latest kernel bro!!!!
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.editor = false;
  boot.loader.systemd-boot.configurationLimit = 10;

  networking.hostName = "${myhostname}"; # My hostname

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Network Manager
  networking.networkmanager = {
    enable = true;
    ensureProfiles = {
      environmentFiles = [ config.sops.templates."wifi.env".path ];
      profiles."casa" = {
        connection = {
          id = "casa";
          type = "wifi";
          autoconnect = true;
        };
        wifi = {
          mode = "infrastructure";
          ssid = "$CASA_SSID";
        };
        wifi-security = {
          key-mgmt = "wpa-psk";
          psk = "$CASA_PSK";
        };
        ipv4.method = "auto";
        ipv6.method = "auto";
      };
    };
  };

  # My TimeZone
  time.timeZone = "America/Recife";

  # My user.
   users.users.${myuser} = {
     isNormalUser = true;
     extraGroups = [ "wheel" ];
     hashedPasswordFile = config.sops.secrets."users/ocoye_password".path;
     packages = with pkgs; [
       tree
     ];
   };

  # Sops + age
  sops.defaultSopsFile = ./secrets/secrets.yaml;
  sops.defaultSopsFormat = "yaml";
  sops.age.keyFile = "/home/ocoye/.config/sops/age/keys.txt";
  sops.secrets."wifi/casa_ssid" = {};
  sops.secrets."wifi/casa_password" = {};
  sops.secrets."users/ocoye_password" = {
    neededForUsers = true;
  };

  sops.templates."wifi.env".content = ''
    CASA_SSID=${config.sops.placeholder."wifi/casa_ssid"}
    CASA_PSK=${config.sops.placeholder."wifi/casa_password"}
  '';

  # Swap
  zramSwap.enable = true;
  boot.kernelParams = [ "systemd.swap=0" ];

  # ====================
  #       Packages
  # ====================
  # Services
  nixpkgs.config.allowUnfree = true; # Closed-source packages

  programs.sway.enable = true;

  stylix = {
    enable = true;
    image = ./Wallpapers/nixos-logo-wallpaper.png;
    polarity = "dark";
  };

  programs.gamemode.enable = true; # Gamemode

  programs.steam = { # Steam (Valve)
    enable = true;
  extraCompatPackages = with pkgs; [
    proton-ge-bin
  ];
    
  };

  # Environment Packages
   environment.systemPackages = with pkgs; [
     # Global Packages
     system-config-printer # For my printer works
     xdg-desktop-portal-gtk # For screenshare works
     xdg-desktop-portal-gnome # For "save file location" box
     oo7-portal # For keyring permission acess
     gnome-control-center # For xdg gnome and gtk applications works
     tuigreet # For greetd
     xwayland # enables xwayland satellite
   ];

  system.stateVersion = "26.05";

}

