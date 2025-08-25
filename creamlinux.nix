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
    version = "1.0.2"; # You might need to adjust this to the actual version of the new AppImage

    # We use fetchurl to download the AppImage from its GitHub releases page.
    # IMPORTANT: You MUST replace the 'url' and 'hash' below with the actual
    # values for the new creaminstaller AppImage.
    # To find the URL: Go to the GitHub repository (Novattz/creamlinux-installer)
    # and look for the "Releases" section to download the AppImage.
    # To find the hash: Set 'hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";'
    # then run 'sudo nixos-rebuild switch --flake .#nixos-personal'. Nix will fail
    # and tell you the correct hash to paste here.
    src = super.fetchurl {
      url = "https://github.com/Novattz/creamlinux-installer/releases/download/v1.0.2-beta/ Creamlinux_1.0.2_amd64.AppImage ";
      hash = "sha256-6b4d6137f9f2d68c7a5b01cb69df3d4114516a91214e9714add99da215d35069="; # Placeholder hash
    };

    # These are common libraries that AppImages often need. You might need to
    # adjust this list if 'creaminstaller' requires specific dependencies.
    # If the AppImage fails to launch, check your system logs for missing libraries.
    extraPkgs = pkgs: with pkgs; [
      libglvnd # Common for GUI applications
      fuse # AppImages often rely on FUSE for mounting
      glib # General utility library
      gtk3 # If it's a GTK-based application
      libsoup # Network library, if the app fetches data
      webkitgtk # If it embeds web views (e.g., for documentation or UI)
      alsa-lib # For audio capabilities
      cups # For printing support
      libxml2 # For XML parsing
      wayland # If it's a Wayland-native app or needs Wayland libraries
      xorg.libXrandr # For screen resolution detection
    ];
  };
}
