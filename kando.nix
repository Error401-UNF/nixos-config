# This file defines a function that takes 'self' and 'super' (from Nixpkgs)
# as arguments and returns a set of packages (an overlay).
{ self, super, inputs, ... }:

let
  # The AppImage is an executable, but we need to ensure its dependencies
  # are available in the Nix store.
  # We use wrapType2, a helper function from appimageTools, to do this.
  kando-appimage = super.appimageTools.wrapType2 {
    name = "kando-appimage";

    # We use fetchurl to download the AppImage from the GitHub releases page.
    # This URL points to version 2.0.0, which you were trying to build previously.
    src = super.fetchurl {
      url = "https://github.com/kando-menu/kando/releases/download/v2.0.0/Kando-2.0.0-x86_64.AppImage";

      # This is a dummy hash. You will need to run `nixos-rebuild switch`
      # to get the correct hash from the error message and replace it here.
      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
    };

    # The AppImage expects a few libraries to be available at runtime.
    # The appimageTools wrapper will ensure these are present.
    extraPkgs = pkgs: with pkgs; [
      libpng
      zlib
      xorg.libX11
    ];
  };

in
{
  # We define a new kando package that is an alias for the wrapped AppImage.
  kando = kando-appimage;
}
