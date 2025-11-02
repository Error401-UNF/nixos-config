{
    description = "Aaron's NixOS";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
        nixunstable.url = "github:NixOS/nixpkgs/nixos-unstable";
        hyprland.url = "github:hyprwm/Hyprland";
        kando = {
            url = "github:kando-menu/kando";
            flake = false;
        };
        home-manager = {
            url = "github:nix-community/home-manager/release-25.05";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        nixos-hardware.url = "github:NixOS/nixos-hardware";
        caelestia-shell = {
            url = "github:caelestia-dots/shell";
            inputs.nixpkgs.follows = "nixunstable";
        };
        caelestia-cli = {
            url = "github:caelestia-dots/cli";
            inputs.nixpkgs.follows = "nixunstable";
        };
        quickshell = {
            url = "github:quickshell-mirror/quickshell";
            inputs.nixpkgs.follows = "nixunstable";
        };
    };

    outputs = { self, nixpkgs, home-manager, nixos-hardware, hyprland, kando, caelestia-shell, quickshell, ... }@inputs:
    let
        lib = nixpkgs.lib;
        system = "x86_64-linux";
        pkgs = nixpkgs.legacyPackages.${system};
    in
    {
        nixosConfigurations.laptop = lib.nixosSystem {
            inherit system;
            modules = [
                ./configuration.nix
                ./modules
                home-manager.nixosModules.home-manager
                nixos-hardware.nixosModules.framework-16-7040-amd

                {
                    nixpkgs.overlays = [
                        (self: super: import ./flakes/kando.nix { inherit self super inputs; })
                        (self: super: import ./flakes/creamlinux.nix { inherit self super; })
                    ];
                }
            ];
            specialArgs = {
                inherit inputs kando;
            };
        };

        homeConfigurations = {
            aaronb = home-manager.lib.homeManagerConfiguration {
                inherit pkgs;
                modules = [ ./flakes/home.nix ];
                extraSpecialArgs = {
                    inherit inputs kando;
                };
            };
        };
    };
}
