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
    version = "1.0.6";
    src = super.fetchurl {
      url = "https://github.com/Novattz/creamlinux-installer/releases/download/v1.0.6-beta/creamlinux.AppImage";
      hash = "sha256-M0ukT3KRI6EUiR4eMO/TruutNg/U+YhJ1O1J3YWmWOk=";
    };
    extraPkgs = pkgs: with pkgs; [
      libpng
      zlib
      xorg.libX11
    ];
  };
}
