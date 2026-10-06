
{pkgs, inputs, ...}:
let
  waterfox = pkgs.callPackage ./waterfox.nix { };
in
{
   environment.systemPackages = [
      inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
      waterfox
   ];
}
