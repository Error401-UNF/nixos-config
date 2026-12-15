{
    description = "Aaron's NixOS";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
        nixunstable.url = "github:NixOS/nixpkgs/nixos-unstable";
        nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
        hyprland.url = "github:hyprwm/Hyprland/v0.57.2";
        nixos-hardware.url = "github:NixOS/nixos-hardware";
        noctalia.url = "github:noctalia-dev/noctalia/v5.7.0";
        luciole.url = "github:noctalia-dev/luciole";
        anime-games-launcher.url = "github:an-anime-team/anime-games-launcher/next";
        noctalia-greeter.url = "github:noctalia-dev/noctalia-greeter";
        ani-cli-src = {
            url = "github:pystardust/ani-cli";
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

        apps.${system}.update-waterfox = {
            type = "app";
            meta.description = "Update modules/waterfox-source.json to the latest Waterfox release";
            program = let
                script = pkgs.writeShellApplication {
                    name = "update-waterfox";
                    runtimeInputs = with pkgs; [ curl jq nix git ];
                    text = ''
                        if [ -n "''${1:-}" ]; then
                            SOURCE_FILE="$1"
                        elif [ -f "./modules/waterfox-source.json" ]; then
                            SOURCE_FILE="./modules/waterfox-source.json"
                        elif REPO_ROOT=$(git rev-parse --show-toplevel 2>/dev/null) && [ -f "$REPO_ROOT/modules/waterfox-source.json" ]; then
                            SOURCE_FILE="$REPO_ROOT/modules/waterfox-source.json"
                        else
                            echo "Error: modules/waterfox-source.json not found. Run from your flake directory or pass the path." >&2
                            exit 1
                        fi

                        LATEST_TAG=$(curl -fsSL "https://api.github.com/repos/BrowserWorks/waterfox/releases/latest" | jq -r '.tag_name')
                        LATEST_VERSION="''${LATEST_TAG#v}"
                        CURRENT_VERSION=$(jq -r '.version' "$SOURCE_FILE")

                        if [ "$LATEST_VERSION" = "$CURRENT_VERSION" ]; then
                            echo "Waterfox is already at the latest version ($CURRENT_VERSION)."
                            exit 0
                        fi

                        URL="https://cdn1.waterfox.net/waterfox/releases/''${LATEST_VERSION}/Linux_x86_64/waterfox-''${LATEST_VERSION}.tar.bz2"
                        echo "Prefetching Waterfox $LATEST_VERSION..."
                        HASH=$(nix store prefetch-file --json "$URL" | jq -r '.hash')

                        jq -n --arg version "$LATEST_VERSION" --arg hash "$HASH" \
                            '{version: $version, hash: $hash}' > "''${SOURCE_FILE}.tmp"
                        mv "''${SOURCE_FILE}.tmp" "$SOURCE_FILE"

                        git -C "$(dirname "$SOURCE_FILE")" add "$(basename "$SOURCE_FILE")" 2>/dev/null || true
                        echo "Updated $SOURCE_FILE to $LATEST_VERSION ($HASH)."
                    '';
                };
            in "${script}/bin/update-waterfox";
        };
    };
}
