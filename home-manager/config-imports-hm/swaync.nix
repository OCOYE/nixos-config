{ config, pkgs, lib, ... }:

{
  services.swaync = {
  enable = true;
  settings = {
    widgets = [
      "title"
      "dnd"
      "mpris"
      "notifications"
    ];
    widget-config = {
      mpris = {
        image-size = 96;
        image-radius = 12;
      };
    };
  };
};
}
