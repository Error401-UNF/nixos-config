{
    description = "Server Nixos";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
        unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
        nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
        hyprland.url = "github:hyprwm/Hyprland/v0.56.1";
        nixos-hardware.url = "github:NixOS/nixos-hardware";
        noctalia.url = "github:noctalia-dev/noctalia/v5.1.0";
        nix-tmodloader.url = "github:andOrlando/nix-tmodloader";
    };

    outputs = { self, nixpkgs, unstable, nixos-hardware, hyprland, noctalia, nix-tmodloader, nix-cachyos-kernel, ... }@inputs:
    let
        lib = nixpkgs.lib;
        system = "x86_64-linux";
        pkgs = nixpkgs.legacyPackages.${system};
    in
    {
        nixosConfigurations.server = lib.nixosSystem {
            inherit system;
            modules = [
                ./configuration.nix
                ./modules
                nix-tmodloader.nixosModules.tmodloader
                {
                    nixpkgs.overlays = [
                        nix-cachyos-kernel.overlays.pinned
                    ];
                }
            ];
            specialArgs = {
                inherit inputs nix-tmodloader;
            };
        };
    };
}
