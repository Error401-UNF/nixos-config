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
    version = "v1.4.1";
    src = super.fetchurl {
      url = "https://github.com/Novattz/creamlinux-installer/releases/download/v1.4.1/Creamlinux_1.4.1_amd64.AppImage";
      hash = "sha256:f7dccb1736dbf8b1f7e0a7aaa52633fed38afc656ae50b97933c78be788d0b50";
    };
    extraPkgs = pkgs: with pkgs; [
      libpng
      zlib
      xorg.libX11
    ];
  };
}
