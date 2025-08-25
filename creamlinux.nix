# This file defines a function that takes 'self' and 'super' (from Nixpkgs)
# as arguments and returns a set of packages (an overlay).
{ self, super, ... }:
let
  inherit (super) lib;
in
{
  # We define the creaminstaller package using the appimageTools wrapper.
  creaminstaller = super.appimageTools.wrapType2 {
    pname = "creaminstaller";
    version = "1.0.2";
    src = super.fetchurl {
      url = "https://github.com/Novattz/creamlinux-installer/releases/download/v1.0.2-beta/Creamlinux_1.0.2_amd64.AppImage";
      hash = "sha256-a01hN/ny1ox6WwHLad89QRRRapEhTpcUrdmdohXTUGk="; # Placeholder hash
    };
    extraPkgs = pkgs: with pkgs; [
      libpng
      zlib
      xorg.libX11
    ];
  };
}
