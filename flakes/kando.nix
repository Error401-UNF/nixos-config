# This file defines a function that takes 'self' and 'super' (from Nixpkgs)
# as arguments and returns a set of packages (an overlay).
{ self, super, inputs, ... }:
let
  inherit (super) lib;
in
{
  # We define the kando package using the appimageTools wrapper.
  kando = super.appimageTools.wrapType2 {
    pname = "kando";
    version = "2.1.0";

    # We use fetchurl to download the AppImage from the GitHub releases page.
    src = super.fetchurl {
      url = "https://github.com/kando-menu/kando/releases/download/v2.1.0/Kando-2.1.0-x86_64.AppImage";

      # This is a dummy hash. You will need to run `nixos-rebuild switch`
      # to get the correct hash from the error message and replace it here.
      hash = "sha256:12c1b2333c6f7a83cdc04fcf83503cb3fd7b4972b6088c8a68a63fbeb0cbd5b9";
    };

    # The AppImage expects a few libraries to be available at runtime.
    # The appimageTools wrapper will ensure these are present.
    extraPkgs = pkgs: with pkgs; [
      libpng
      zlib
      xorg.libX11
    ];
  };
}
