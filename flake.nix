{
    description = "Aaron's NixOS";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
        nixunstable.url = "github:NixOS/nixpkgs/nixos-unstable";
        nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
        hyprland.url = "github:hyprwm/Hyprland/v0.57.1";
        nixos-hardware.url = "github:NixOS/nixos-hardware";
        noctalia.url = "github:noctalia-dev/noctalia/v5.6.0";
        luciole.url = "github:noctalia-dev/luciole";
        anime-games-launcher.url = "github:an-anime-team/anime-games-launcher/next";
        noctalia-greeter.url = "github:noctalia-dev/noctalia-greeter";
        ani-cli-src = {
            url = "github:pystardust/ani-cli/next";
            flake = false;
        };
        mass-combat-app.url = "github:Error401-UNF/Mass-Combat-Decider/v0.2.7";
        creamlinux-installer = {
            url = "github:Novattz/creamlinux-installer";
            flake = false;
        };
    };

    outputs = { self, nixpkgs, nixunstable, mass-combat-app, nixos-hardware,  hyprland, noctalia, ani-cli-src, nix-cachyos-kernel, creamlinux-installer, anime-games-launcher, ... }@inputs:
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
                };
            };
        };
    };
}
