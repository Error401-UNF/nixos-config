{ pkgs, lib, fetchurl, stdenv, makeWrapper, copyDesktopItems, makeDesktopItem, ... }:

let
  pname = "waterfox";
  sourceInfo = builtins.fromJSON (builtins.readFile ./waterfox-source.json);
  inherit (sourceInfo) version hash;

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
    inherit hash;
  };

  nativeBuildInputs = [ makeWrapper copyDesktopItems ];
  buildInputs = runtimeLibs;

  desktopItems = [
    (makeDesktopItem {
      name = "waterfox";
      exec = "waterfox %u";
      icon = "waterfox";
      desktopName = "Waterfox";
      genericName = "Web Browser";
      comment = "Waterfox Web Browser";
      startupWMClass = "waterfox";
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

    # Handle desktop icon location
    if [ -f $out/opt/waterfox/browser/chrome/icons/default/default128.png ]; then
      cp $out/opt/waterfox/browser/chrome/icons/default/default128.png $out/share/pixmaps/waterfox.png
    elif [ -f $out/opt/waterfox/browser/icons/mozicon128.png ]; then
      cp $out/opt/waterfox/browser/icons/mozicon128.png $out/share/pixmaps/waterfox.png
    fi

    # Wrap the main executable
    makeWrapper $out/opt/waterfox/waterfox $out/bin/waterfox \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
      --set-default HOME "\$HOME" \
      --set MOZ_LEGACY_PROFILES 1 \
      --set MOZ_ALLOW_DOWNGRADE 1

    # Also wrap waterfox-bin if present so internal self-exec calls hit wrapped libraries
    if [ -f $out/opt/waterfox/waterfox-bin ]; then
      makeWrapper $out/opt/waterfox/waterfox-bin $out/bin/waterfox-bin \
        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
        --set-default HOME "\$HOME" \
        --set MOZ_LEGACY_PROFILES 1 \
        --set MOZ_ALLOW_DOWNGRADE 1
    fi

    runHook postInstall
  '';
}
