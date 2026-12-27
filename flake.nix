{
  description = "Multi-host NixOS configuration for ocoyeNotebook and ocoyePC";

  # ============================================================================
  # Inputs
  # ============================================================================
  inputs = {
    # Core NixOS package repositories
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    # Declarative Flatpak management
    nix-flatpak.url = "github:gmodena/nix-flatpak";

    # System-wide theming
    stylix.url = "github:nix-community/stylix/release-26.11";

    # Encrypted secrets management (sops-nix)
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # User environment management (Home Manager)
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
 
    # Declarate neovim using Nix
    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.11";
    };
  };

  # ============================================================================
  # Outputs
  # ============================================================================
  outputs = {
    self,
    nixpkgs,
    nixpkgs-unstable,
    home-manager,
    nix-flatpak,
    stylix,
    sops-nix,
    nixvim,
    ...
  }@inputs:
    let
      # Shared system architecture and primary user
      system = "x86_64-linux";
      myuser = "ocoye";

      # Instantiate unstable packages with unfree software enabled
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };

      # Helper function to build a complete NixOS host configuration
      mkHost = { hostname, hostModule, homeModule }:
        nixpkgs.lib.nixosSystem {
          inherit system;

          # Arguments passed down to all NixOS modules
          specialArgs = {
            inherit inputs myuser pkgs-unstable;
            myhostname = hostname;
          };

          modules = [
            # 1. External NixOS modules
            stylix.nixosModules.stylix
            nix-flatpak.nixosModules.nix-flatpak
            sops-nix.nixosModules.sops

            # 2. Shared base configuration and host-specific overrides
            ./common/configuration.nix
            hostModule

            # 3. Home Manager integration (shared base + host-specific user config)
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = { inherit inputs pkgs-unstable; };
                users.${myuser} = {
                  imports = [
                    nixvim.homeModules.nixvim
                    ./home-manager/home.nix
                    homeModule
                  ];
                };
              };
            }
          ];
        };
    in
    {
      # ========================================================================
      # Host Definitions
      # ========================================================================
      nixosConfigurations = {
        ocoyeNotebook = mkHost {
          hostname = "ocoyeNotebook";
          hostModule = ./hosts/ocoyeNotebook;
          homeModule = ./hosts/ocoyeNotebook/home.nix;
        };

        ocoyePC = mkHost {
          hostname = "ocoyePC";
          hostModule = ./hosts/ocoyePC;
          homeModule = ./hosts/ocoyePC/home.nix;
        };
      };
    };
}
