{ config, lib, pkgs, inputs, pkgs-unstable, myuser, myhostname, stylix, ... }:

{
  imports =
    [ 
      ./config-imports/flatpak.nix # flatpak-nix and flatpaks
      ./config-imports/printer_EPSONL3150.nix # Configuration to my EpsonL3150 works
      ./config-imports/sound.nix # To sound works (pipewire)
      ./config-imports/fonts.nix # Fonts to my system
      ./config-imports/greetd_and_tuigreet.nix # Login system TUI (greetd + tuigreet)
      ./config-imports/virt-manager.nix # virtual machine
      ./config-imports/hardware-graphics.nix # hardware graphics
      ./config-imports/docker.nix # docker
      ./config-imports/tailscale.nix # tailscale
    ];

  # ====================
  #      BootLoader
  # ====================
  boot.kernelPackages = pkgs.linuxPackages_latest; # Latest kernel bro!!!!
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.editor = false;
  boot.loader.systemd-boot.configurationLimit = 10;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Network Manager
  networking.networkmanager.enable = true;
  networking.firewall.enable = true;

  # My TimeZone
  time.timeZone = "America/Recife"; 

  # My user.
   users.users.${myuser} = {
     isNormalUser = true;
     extraGroups = [ "wheel" "docker" ];
     hashedPasswordFile = config.sops.secrets."users/ocoye_password".path;
     packages = with pkgs; [
       tree
     ];
   };

  # Sops + age
  sops.defaultSopsFile = ./secrets/secrets.yaml;
  sops.defaultSopsFormat = "yaml";
  sops.age.keyFile = "/var/lib/sops-nix/keys.txt";
  sops.secrets."users/ocoye_password" = {
    neededForUsers = true;
  };

  # Swap
  zramSwap.enable = true;
  boot.kernelParams = [ "systemd.swap=0" ];

  programs.dconf.enable = true;
  systemd.tmpfiles.rules = [
    "d /home/ocoye/.config/dconf 0755 ocoye users -"
  ];

  # ====================
  #       Packages
  # ====================
  # Services
  nixpkgs.config.allowUnfree = true; # Closed-source packages

  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  xdg.portal = {
    enable = true;
    wlr = {
      enable = true;
      settings.screencast = {
        chooser_type = "simple";
        chooser_cmd = "${pkgs.slurp}/bin/slurp -f 'Monitor: %o' -or";
      };
    };
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  
  stylix = {
    enable = true;
    image = ./Wallpapers/spotted-jellyfish-drifting-against-black-water.jpg;
    polarity = "dark";
  };

  home-manager.backupFileExtension = "backup"; # Home-Manager backup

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
     oo7-portal # For keyring permission acess
     gnome-control-center # For xdg gnome and gtk applications works
     tuigreet # For greetd
   ];

  system.stateVersion = "26.05";

}

