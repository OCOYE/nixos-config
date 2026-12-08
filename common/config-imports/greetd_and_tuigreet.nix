{ config, libs, pkgs, ... }:

# =====================
#  Greetd and Tuigreet
# =====================

{
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "tuigreet --cmd sway"; # Starts Niri after login
        user = "greeter";
      };
    };
  };
}

