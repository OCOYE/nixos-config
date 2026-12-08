{ ... }:

{
  # Placeholder temporário até gerar o hardware-configuration.nix do PC novo
  fileSystems."/" = {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };
}
