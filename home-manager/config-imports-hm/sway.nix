{ config, lib, pkgs, ... }:

let
  mod = "Mod4";
in
{
  wayland.windowManager.sway = {
    enable = true;
    config = {
      modifier = mod;
      terminal = "kitty";
      menu = "fuzzel";
      bars = [];

      defaultWorkspace = "workspace number 1";

      keybindings = lib.mkOptionDefault {
        "${mod}+Shift+n" = "exec ${pkgs.swaynotificationcenter}/bin/swaync-client -t -sw";
        "Print" = "exec sh -c 'mkdir -p \"$HOME/Pictures/Screenshots\" && ${pkgs.sway-contrib.grimshot}/bin/grimshot savecopy screen \"$HOME/Pictures/Screenshots/$(${pkgs.coreutils}/bin/date +%Y_%m_%d_HMS_%H_%M_%S).jpg\"'";
        "Shift+Print" = "exec sh -c 'mkdir -p \"$HOME/Pictures/Screenshots\" && ${pkgs.sway-contrib.grimshot}/bin/grimshot savecopy area \"$HOME/Pictures/Screenshots/$(${pkgs.coreutils}/bin/date +%Y_%m_%d_HMS_%H_%M_%S).jpg\"'";
      };

      input = {
        "type:keyboard" = {
          xkb_layout = "br";
          xkb_variant = "abnt2";
        };
      };

      output = {
        "*" = {
          scale = "1";
        };
      };

      startup = [
        { command = "${pkgs.waybar}/bin/waybar"; }
        { command = "${pkgs.swaynotificationcenter}/bin/swaync"; }
      ];
    };
  };
}
