{
    description = "Aaron's NixOS";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";
        nixpkgs-unstable.url = "nixpkgs/nixos-unstable";
        home-manager = {
            url = "github:nix-community/home-manager/0b491b460f52e87e23eb17bbf59c6ae64b7664c1";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        nixos-hardware.url = "github:NixOS/nixos-hardware";
    };

    outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, nixos-hardware, ... }@inputs:
    let
        lib = nixpkgs.lib;
        system = "x86_64-linux";
        pkgs = nixpkgs.legacyPackages.${system};
        pkgs-unstable = nixpkgs-unstable.legacyPackages.${system};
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
                    inherit pkgs-unstable;
                    inherit inputs;
                };
        };

        homeConfigurations = {
            aaronb = home-manager.lib.homeManagerConfiguration {
                inherit pkgs;
                modules = [ ./home.nix ];
                extraSpecialArgs = {
                    inherit pkgs-unstable;
                    inherit inputs;
                };
            };
        };
    };
}
