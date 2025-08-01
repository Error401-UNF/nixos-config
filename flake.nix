{
    description = "Aaron's NixOS";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
        hyprland.url = "github:hyprwm/Hyprland";
        kando = {
            url = "github:kando-menu/kando/v2.0.0";
            flake = false;
        };
        home-manager = {
            url = "github:nix-community/home-manager/release-25.05";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        nixos-hardware.url = "github:NixOS/nixos-hardware";
    };

    outputs = { self, nixpkgs, home-manager, nixos-hardware, hyprland, ... }@inputs:
    let
        lib = nixpkgs.lib;
        system = "x86_64-linux";
        pkgs = nixpkgs.legacyPackages.${system};
    in
    {
        nixosConfigurations.nixos-personal = lib.nixosSystem {
            inherit system;
            modules = [
                ./configuration.nix
                ./modules

                home-manager.nixosModules.home-manager
                nixos-hardware.nixosModules.framework-16-7040-amd
            ];
            specialArgs = {
                inherit inputs;
            };
        };

        homeConfigurations = {
            aaronb = home-manager.lib.homeManagerConfiguration {
                inherit pkgs;
                modules = [ ./home.nix ];
                extraSpecialArgs = {
                    inherit inputs;
                };
            };
        };
    };
}
