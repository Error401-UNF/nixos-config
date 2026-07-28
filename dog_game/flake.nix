{
  description = "Dog Game 2017";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }:
    let
      systems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      # Standard packages output (if invoked directly via nix build)
      packages = forAllSystems (system: {
        default = nixpkgs.legacyPackages.${system}.callPackage ./package.nix { };
      });

      # Export the overlay so downstream NixOS evaluates it using system pkgs
      overlays.default = final: prev: {
        dog-game-2017 = final.callPackage ./package.nix { };
      };
    };
}
