{ config, pkgs, lib, ... }:

{
  programs.kitty = {
    enable = true;
    settings = {
      background_opacity = lib.mkForce "0.85";
      background_blur = 1;
    };
  };
}
