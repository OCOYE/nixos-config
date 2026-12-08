{
  description = "A simple NixOS flake";

  # ====================
  #       Inputs
  # ====================

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11"; # nixos stable (principal)
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable"; # nixos unstable
    nix-flatpak.url = "github:gmodena/nix-flatpak"; # nix-flatpak
    stylix.url = "github:nix-community/stylix/release-26.11"; # stylix
    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11"; # home-manager nixos stable (principal)
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # ====================
  #       Outputs
  # ====================

  outputs = { self, nixpkgs, home-manager, nix-flatpak, nixpkgs-unstable, stylix, sops-nix, ... }@inputs:
    let
      # SYSTEM
      system = "x86_64-linux";
      myuser = "ocoye";

      # PKGS-UNSTABLE
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true; # Accept NonFree softwares in pkgs-unstable
      };

      # Função que monta cada host com toda a sua base comum
      mkHost = hostname: hostPath: nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {
          inherit inputs myuser pkgs-unstable;
          myhostname = hostname;
        };

        modules = [
          stylix.nixosModules.stylix
          nix-flatpak.nixosModules.nix-flatpak
          sops-nix.nixosModules.sops
          ./common/configuration.nix
          hostPath

          # HOME-MANAGER
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs pkgs-unstable; };
            home-manager.users.${myuser} = ./home-manager/home.nix;
          }
        ];
      };
    in
    {
      nixosConfigurations = {
        ocoyeNotebook = mkHost "ocoyeNotebook" ./hosts/ocoyeNotebook;
        ocoyePC = mkHost "ocoyePC" ./hosts/ocoyePC;
      };
    };
}
