{ config, lib, pkgs, myuser, ... }:

{
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;
  users.users.${myuser}.extraGroups = [ "libvirtd" ];
}
