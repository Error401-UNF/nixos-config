{
    description = "Aaron's NixOS";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
        nixunstable.url = "github:NixOS/nixpkgs/nixos-unstable";
        nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
        waterfox = {
            url = "github:BrowserWorks/waterfox/current";
            flake = false;
        };
        hyprland.url = "github:hyprwm/Hyprland/5a78b5e927345860a27e2893bf894f97ee620c48";
        nixos-hardware.url = "github:NixOS/nixos-hardware";
        noctalia.url = "github:noctalia-dev/noctalia/v5.2.1";
        anime-games-launcher.url = "github:an-anime-team/anime-games-launcher/next";
        noctalia-greeter.url = "github:noctalia-dev/noctalia-greeter";
        arrpc-src = {
            url = "github:OpenAsar/arrpc";
            flake = false;
        };

        ani-cli-src = {
            url = "github:pystardust/ani-cli/next";
            flake = false;
        };
        mass-combat-app.url = "github:Error401-UNF/Mass-Combat-Decider/v0.2.6";
        creamlinux-installer = {
            url = "github:Novattz/creamlinux-installer";
            flake = false;
        };
    };

    outputs = { self, nixpkgs, nixunstable, mass-combat-app, nixos-hardware,  hyprland, noctalia, ani-cli-src, waterfox, nix-cachyos-kernel, arrpc-src, creamlinux-installer, anime-games-launcher, ... }@inputs:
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
                anime-games-launcher.nixosModules.anime-games-launcher
                nixos-hardware.nixosModules.framework-16-7040-amd
                {
                    nixpkgs.overlays = [
                        nix-cachyos-kernel.overlays.pinned
                        (final: prev:  {
                            ani-cli = prev.ani-cli.overrideAttrs (old: {
                                src = inputs.ani-cli-src;
                                version = "fix";
                                runtimeInputs = old.runtimeInputs ++ [ final.botan3 ];
                            });
                        })
                        (final: prev: {
                            anime-games-launcher = prev.writeShellScriptBin "anime-games-launcher" ''
                            exec ${prev.steam-run}/bin/steam-run ${inputs.anime-games-launcher.packages.${prev.stdenv.hostPlatform.system}.anime-games-launcher}/bin/anime-games-launcher "$@"
                            '';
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
    };
}
