{ pkgs, lib, fetchurl, stdenv, makeWrapper, copyDesktopItems, makeDesktopItem, ... }:

let
  pname = "waterfox";
  version = "6.7.6";

  runtimeLibs = with pkgs; [
    glibc
    alsa-lib
    dbus
    glib
    gtk3
    atk
    cairo
    gdk-pixbuf
    jellyfin-ffmpeg
    libpcap
    libGL
    libxkbcommon
    pango
    libX11
    libXfixes
    libXcomposite
    libXcursor
    libXdamage
    libXext
    libXi
    libXrandr
    libXrender
    libXtst
    libxcb
  ];
in
stdenv.mkDerivation {
  inherit pname version;

  src = fetchurl {
    url = "https://cdn1.waterfox.net/waterfox/releases/${version}/Linux_x86_64/waterfox-${version}.tar.bz2";
    hash = "sha256-kxY7aDUaWKTWZFchm5Xvhv5wZqZSTYG7bKvXR956kFY==";
  };

  nativeBuildInputs = [ makeWrapper copyDesktopItems ];
  buildInputs = runtimeLibs;

desktopItems = [
    (makeDesktopItem {
      name = "waterfox"; # Generates waterfox.desktop
      exec = "waterfox %u";
      icon = "waterfox";
      desktopName = "Waterfox";
      genericName = "Web Browser";
      categories = [ "Network" "WebBrowser" ];
      mimeTypes = [
        "text/html"
        "text/xml"
        "application/xhtml+xml"
        "application/vnd.mozilla.xul+xml"
        "x-scheme-handler/http"
        "x-scheme-handler/https"
        "x-scheme-handler/ftp"
      ];
    })
  ];

installPhase = ''
    runHook preInstall

    mkdir -p $out/opt/waterfox $out/bin $out/share/pixmaps
    cp -r * $out/opt/waterfox/
    cp $out/opt/waterfox/browser/chrome/icons/default/default128.png $out/share/pixmaps/waterfox.png

    # Use --run to set user environment variables dynamically at launch time
    makeWrapper $out/opt/waterfox/waterfox $out/bin/waterfox \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
      --run 'export HOME="''${HOME:-/home/$USER}"' \
      --run 'export WATERFOX_DATA_DIR="''${HOME}/.waterfox"'

    runHook postInstall
  '';
}
