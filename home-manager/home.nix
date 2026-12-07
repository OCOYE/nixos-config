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
  ];

# ====================
#         Home
# ====================
  
  programs.yt-dlp = {
    enable = true;
    package = pkgs-unstable.yt-dlp;
  };

  home.packages = with pkgs; [
    libnotify
    neovim
    pavucontrol
    wget
    waybar
    swaybg
    mpv
    imv
    fastfetch
    rmpc
    mpc    
    wl-clipboard
    ffmpeg
    neovim
    grim
    slurp
    sway-contrib.grimshot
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
    "sway/config".source = ./dotfiles/sway/config; # Sway dotfiles
    "waybar/config.jsonc".source = ./dotfiles/waybar/config.jsonc; # Waybar dotfiles (config.jsonc)
    "waybar/style.css".source = ./dotfiles/waybar/style.css; # Waybar dotfiles (style.css)
    "rmpc/config.ron".source = ./dotfiles/rmpc/config.ron; # rmpc + mpd player
    "yazi/keymap.toml".source = ./dotfiles/yazi/keymap.toml; # yazi config (keymap.toml)
  };
  home.stateVersion = "26.05"; # Version
}
  
