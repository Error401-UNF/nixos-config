{
    description = "Aaron's NixOS";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
        nixunstable.url = "github:NixOS/nixpkgs/nixos-unstable";
        nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
        hyprland.url = "github:hyprwm/Hyprland/v0.55.4";
        home-manager = {
            url = "github:nix-community/home-manager/release-26.05";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        nixos-hardware.url = "github:NixOS/nixos-hardware";
        caelestia-shell = {
            url = "github:caelestia-dots/shell/v2.0.3";
        };
        caelestia-cli = {
            url = "github:caelestia-dots/cli/v1.1.0";
        };
        arrpc-src = {
            url = "github:OpenAsar/arrpc/3.7.0";
            flake = false;
        };

        ani-cli-src = {
            url = "github:pystardust/ani-cli/coolans_patches";
            flake = false;
        };
        mass-combat-app.url = "github:Error401-UNF/Mass-Combat-Decider/v0.2.1";
    };

    outputs = { self, nixpkgs, nixunstable, mass-combat-app, home-manager, nixos-hardware, hyprland, caelestia-shell, ani-cli-src, nix-cachyos-kernel, arrpc-src, ... }@inputs:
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
                    home-manager.users.aaronb = import ./flakes/home.nix;
                }
                {
                    nixpkgs.overlays = [
                        nix-cachyos-kernel.overlays.pinned
                        (self: super: import ./flakes/creamlinux.nix { inherit pkgs; })
                        (final: prev: {
                            ani-cli = prev.ani-cli.overrideAttrs (oldAttrs: {
                                src = ani-cli-src;
                                version = "master";
                            });
                        })
                    ];
                }
            ];
            specialArgs = {
                inherit inputs;
                unstable = import nixunstable {
                    system = "x86_64-linux";
                    config.allowUnfree = true;
                    overlays = [
                    (final: prev: {
                        arrpc = (prev.arrpc.overrideAttrs (oldAttrs: rec {
                        version = "3.7.0";
                        src = arrpc-src;
                        npmDepsHash = "sha256-GNXQLOTuu+7QWjx1Y+eaAon70jj7XC3p5a7z7qJOB+Q=";
                        npmDeps = oldAttrs.npmDeps.overrideAttrs (oldNpmAttrs: {
                            name = "arrpc-3.7.0-npm-deps";
                            inherit src;
                            hash = npmDepsHash;
                        });
                       postPatch = (oldAttrs.postPatch or "") + ''
                        sed -i 's/^\[/\[{"aliases": [], "executables": [{"is_launcher": false, "name": "Silksong", "os": "linux"}], "id": "1030300", "name": "Hollow Knight Silksong"},/' src/process/detectable.json
                        '';
                        }));
                    })
                    ];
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
