{
    description = "Aaron's NixOS";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
        nixunstable.url = "github:NixOS/nixpkgs/nixos-unstable";
        nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-24.11";
        nixpkgs-caelestia.url = "github:NixOS/nixpkgs/e777a6e23a48f8310cf5c2b0d51ced440f7e3e57";
        hyprland = {
            url = "github:hyprwm/Hyprland/v0.54.3";
            inputs.nixpkgs.follows = "nixunstable";
        };
        kando = {
            url = "github:kando-menu/kando";
            flake = false;
        };
        home-manager = {
            url = "github:nix-community/home-manager/release-25.11";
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
        aagl = {
            url = "github:ezKEa/aagl-gtk-on-nix";
            inputs.nixpkgs.follows = "nixunstable";
        };

        ani-cli-src = {
            url = "github:pystardust/ani-cli";
            flake = false;
        };
    };

    outputs = { self, nixpkgs, nixunstable, home-manager, nixos-hardware, hyprland, kando, caelestia-shell, quickshell, aagl, ani-cli-src, ... }@inputs:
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
                        (self: super: import ./flakes/kando.nix { inherit self super inputs; })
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
                                # If the version changed significantly, you might need to
                                # update the version string manually for clarity
                                version = "master";
                            });
                        })
                    ];
                }
            ];
            specialArgs = {
                inherit inputs kando;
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
                    inherit inputs kando;
                };
            };
        };
    };
}
