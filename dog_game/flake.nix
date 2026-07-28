{
  description = "Dog Game 2017 Nix Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable"; # Or nixos-24.11 / nixos-26.05
  };

  outputs = { self, nixpkgs, ... }:
    let
      # Supported system architectures
      systems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      # Standard package output
      packages = forAllSystems (system: {
        default = self.packages.${system}.dog-game-2017;
        dog-game-2017 = nixpkgs.legacyPackages.${system}.callPackage ./package.nix { };
      });

      # Overlay so you can easily pull `pkgs.dog-game-2017` into NixOS
      overlays.default = final: prev: {
        dog-game-2017 = final.callPackage ./package.nix { };
      };
    };
}
