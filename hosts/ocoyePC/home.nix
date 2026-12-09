{ config, pkgs, pkgs-unstable, ... }:

{
 xdg.configFile = {
    "waybar/config.jsonc".source = ./dotfiles/waybar/config.jsonc; # Waybar dotfiles >
  };
}
