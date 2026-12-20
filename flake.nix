{
  description = "FlakeOS - A beautiful, fun & agentic NixOS-based Linux distribution";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Hyprland for Wayland compositor
    hyprland.url = "github:hyprwm/Hyprland";

    # Hardware quirks
    nixos-hardware.url = "github:NixOS/nixos-hardware";
  };

  outputs = { self, nixpkgs, home-manager, hyprland, nixos-hardware, ... }@inputs:
  let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};

    # FlakeOS version
    version = "1.0.0";

    # Common modules used across all configurations
    commonModules = [
      ./nixos/configuration.nix
      ./nixos/modules/desktop.nix
      ./nixos/modules/packages.nix
      ./nixos/modules/theming.nix
      home-manager.nixosModules.home-manager
      {
        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
      }
    ];
  in
  {
    # NixOS configurations
    nixosConfigurations = {
      # Default FlakeOS installation
      flakeos = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs version; };
        modules = commonModules ++ [
          ./nixos/hardware/default.nix
        ];
      };

      # FlakeOS for Apple Silicon
      flakeos-aarch64-apple = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        specialArgs = { inherit inputs version; };
        modules = commonModules ++ [
          nixos-hardware.nixosModules.apple-t2
          ./nixos/hardware/apple-silicon.nix
        ];
      };

      # FlakeOS for Qualcomm Snapdragon
      flakeos-aarch64-qualcomm = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        specialArgs = { inherit inputs version; };
        modules = commonModules ++ [
          ./nixos/hardware/qualcomm.nix
        ];
      };

      # ISO image for installation
      flakeos-iso = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs version; };
        modules = commonModules ++ [
          "${nixpkgs}/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares.nix"
          ./nixos/iso.nix
        ];
      };
    };

    # Development shell
    devShells.${system}.default = pkgs.mkShell {
      buildInputs = with pkgs; [
        nixpkgs-fmt
        nil
        statix
      ];
    };

    # Packages
    packages.${system} = {
      # Build ISO image
      iso = self.nixosConfigurations.flakeos-iso.config.system.build.isoImage;
    };
  };
}
