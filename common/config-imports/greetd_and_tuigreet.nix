{ config, lib, pkgs, ... }:

# =====================
#  Greetd and Tuigreet
# =====================

let
  swaySession = pkgs.writeShellScript "sway-session" ''
    export XDG_SESSION_TYPE=wayland
    export XDG_SESSION_DESKTOP=sway
    export XDG_CURRENT_DESKTOP=sway
    exec ${config.programs.sway.package}/bin/sway
  '';
in
{
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd ${swaySession}";
        user = "greeter";
      };
    };
  };
}


