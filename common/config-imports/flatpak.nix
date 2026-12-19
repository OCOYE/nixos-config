{ config, lib, pkgs, ... }:

# ====================
#       Flatpak
# ====================

{
  services.flatpak.enable = true; # Flatpak
  services.flatpak.update.onActivation = true;
  services.flatpak.packages = [
    "org.vinegarhq.Sober" # Sober (or Roblox)
    "com.discordapp.Discord" # Discord
  ];
}
