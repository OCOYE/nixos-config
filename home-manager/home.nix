{ config, pkgs, pkgs-unstable, lib, ... }:


# Git
{
  imports = [
    ./config-imports-hm/git.nix
    ./config-imports-hm/mpd.nix
    ./config-imports-hm/ssh.nix
    ./config-imports-hm/mpd-mpris.nix
    ./config-imports-hm/yazi.nix
    ./config-imports-hm/firefox/firefox.nix
    ./config-imports-hm/kitty.nix
    ./config-imports-hm/swaync.nix
    ./config-imports-hm/sway.nix
    ./config-imports-hm/nixvim.nix    
  ];

# ====================
#         Home
# ====================
  
  programs.yt-dlp = {
    enable = true;
    package = pkgs-unstable.yt-dlp;
  };

  programs.mpv = {
    enable = true;
    config = {
      volume = 38;
    };
  };

  home.packages = with pkgs; [
    libnotify
    pavucontrol
    wget
    waybar
    swaybg
    imv
    fastfetch
    rmpc
    mpc    
    wl-clipboard
    ffmpeg
    grim
    slurp
    sway-contrib.grimshot
    pkgs-unstable.pipe-viewer
  ];
  
  
  programs.fuzzel.enable = true;
  
# =====================
# Files and Directories
# =====================

  # ~
  home.file = {
    ".bashrc".source = ./dotfiles/bashrc/.bashrc; # bashrc config (to fastfetch)
  };

  # ~/.config/
  xdg.configFile = {
    "waybar/style.css".source = ./dotfiles/waybar/style.css; # Waybar dotfiles (style.css)
    "rmpc/config.ron".source = ./dotfiles/rmpc/config.ron; # rmpc + mpd player
    "yazi/keymap.toml".source = ./dotfiles/yazi/keymap.toml; # yazi config (keymap.toml)
  };
  home.stateVersion = "26.05"; # Version
}
  
