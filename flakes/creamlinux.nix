# This file defines a function that takes 'self' and 'super' (from Nixpkgs)
# as arguments and returns a set of packages (an overlay).
{pkgs, ... }:
let
  creamlinux = import (pkgs.fetchFromGitHub {
    owner = "Novattz";
    repo = "creamlinux-installer";
    rev = "85873379f3dc3b776423d2507e90d5b79b37a6ec"; # replace with a commit hash to pin the version
    hash = ""; # paste the value returned by the error your rebuild will output
  }) { inherit pkgs; };
in
{
  environment.systemPackages = [ creamlinux ];
}
