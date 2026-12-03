{ config, lib, pkgs, ... }:

# ====================
#       Flatpak
# ====================

{
  services.flatpak.enable = true; # Flatpak
  services.flatpak.packages = [
    "org.vinegarhq.Sober" # Sober (or Roblox)
    "com.discordapp.Discord" # Discord
    "net.davidotek.pupgui2" # Install ProtonUp-Qt
  ];
}
