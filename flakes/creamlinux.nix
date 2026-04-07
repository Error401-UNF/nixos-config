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
    version = "v1.5.0";
    src = super.fetchurl {
      url = "https://gitlab.com/api/v4/projects/80873044/packages/generic/creamlinux/1.5.0/Creamlinux_1.5.0_amd64.AppImage";
      hash = "sha256:/2Xgwq+YGq5X3zWq0D4CGOWEqJzg3a00jQdBrxmx1ik=";
    };
    extraPkgs = pkgs: with pkgs; [
      libpng
      zlib
      xorg.libX11
    ];
  };
}
