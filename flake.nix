{
    description = "Aaron's NixOS";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
        nixunstable.url = "github:NixOS/nixpkgs/nixos-unstable";
        nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
        hyprland.url = "github:hyprwm/Hyprland/v0.54.3";
        home-manager = {
            url = "github:nix-community/home-manager/release-25.11";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        nixos-hardware.url = "github:NixOS/nixos-hardware";
        caelestia-shell = {
            url = "github:caelestia-dots/shell/v1.6.1";
            inputs.nixpkgs.follows = "nixunstable";
        };
        caelestia-cli = {
            url = "github:caelestia-dots/cli/v1.0.7";
            inputs.nixpkgs.follows = "nixunstable";
        };
        aagl = {
            url = "github:ezKEa/aagl-gtk-on-nix";
            inputs.nixpkgs.follows = "nixunstable";
        };

        ani-cli-src = {
            url = "github:pystardust/ani-cli";
            flake = false;
        };
    };

    outputs = { self, nixpkgs, nixunstable, home-manager, nixos-hardware, hyprland, caelestia-shell, aagl, ani-cli-src, nix-cachyos-kernel, ... }@inputs:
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
                inputs.aagl.nixosModules.default
                {
                    imports = [ aagl.nixosModules.default ];
                    nix.settings = aagl.nixConfig;
                    programs.anime-games-launcher.enable = true;
                    aagl.enableNixpkgsReleaseBranchCheck = false;
                    home-manager.users.aaronb = import ./flakes/home.nix;
                }
                {
                    nixpkgs.overlays = [
                        (self: super: import ./flakes/creamlinux.nix { inherit self super; })
                        (self: super: {
                            arrpc = super.arrpc.overrideAttrs (old: {
                            postPatch = ''
                                sed -i 's/^\[/\[{"aliases": [], "executables": [{"is_launcher": false, "name": "Endfield.exe", "os": "win32"}, {"is_launcher": false, "name": "endfield.exe", "os": "win32"}], "id": "1461154307171811401", "name": "Arknights: Endfield"},/' src/process/detectable.json
                            '';
                            });
                        })
                        (final: prev: {
                            ani-cli = prev.ani-cli.overrideAttrs (oldAttrs: {
                                src = ani-cli-src;
                                version = "master";
                            });
                        })
                        nix-cachyos-kernel.overlays.default

                    ];
                }
            ];
            specialArgs = {
                inherit inputs;
                unstable = import nixunstable {
                    system = "x86_64-linux";
                    config.allowUnfree = true;
                };
            };
        };

        homeConfigurations = {
            aaronb = home-manager.lib.homeManagerConfiguration {
                inherit pkgs;
                modules = [ ./flakes/home.nix ];
                extraSpecialArgs = {
                    inherit inputs;
                };
            };
        };
    };
}
