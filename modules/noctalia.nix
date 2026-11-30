
{pkgs, inputs, ...}:
let
  waterfox = pkgs.callPackage ./waterfox.nix { };
in
{
  imports = [ inputs.luciole.nixosModules.default ];
  environment.systemPackages = [
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    waterfox
  ];


  programs.luciole.enable = true;
  services.gvfs.enable = true;
}
