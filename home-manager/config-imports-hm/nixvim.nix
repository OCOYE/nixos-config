{ config, pkgs, ... }:

{
  programs.nixvim = {
    enable = true;
    plugins = {
      neo-tree.enable = true;
    };
  };


}
