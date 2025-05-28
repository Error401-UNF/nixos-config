{
    description = "Aaron's NixOS";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
        nixpkgs-unstable.url = "nixpkgs/nixos-unstable";
        home-manager = {
            url = "github:nix-community/home-manager/release-25.05";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        nixos-hardware.url = "github:NixOS/nixos-hardware";
        aagl.url = "github:ezKEa/aagl-gtk-on-nix/release-25.05";
        aagl.inputs.nixpkgs.follows = "nixpkgs";
    };

    outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, nixos-hardware, aagl, ... }@inputs:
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
                    {
                        imports = [ aagl.nixosModules.default ];
                        nix.settings = aagl.nixConfig;
                        programs.honkers-railway-launcher.enable = true;
                        programs.sleepy-launcher.enable = true;
                        environment.variables = {
                            GSK_RENDERER = "opengl";
                        };
                    }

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
