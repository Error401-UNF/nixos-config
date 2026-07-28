{
  lib,
  stdenvNoCC,
  requireFile,
  autoPatchelfHook,
  # Runtime dependencies
  alsa-lib,
  dbus,
  embree,
  enet,
  fontconfig,
  freetype,
  glib,
  glslang,
  graphite2,
  harfbuzzFull,
  icu,
  libdecor,
  libjpeg,
  libpulseaudio,
  libtheora,
  libwebp,
  libx11,
  libxcursor,
  libxext,
  libxinerama,
  libxi,
  libxkbcommon,
  libxrandr,
  libxrender,
  mbedtls,
  miniupnpc,
  openxr-loader,
  sdl3,
  speechd-minimal,
  systemdLibs,
  wayland,
  wslay,
  zstd,
  # Additional dynamic link dependencies often needed by Linux game engines
  libGL,
  vulkan-loader,
}:


stdenvNoCC.mkDerivation rec {
  pname = "dog-game-2017";
  version = "1.0.0";

  src = requireFile {
    name = "dog-game-2017-v1.0.0.x86_64";
    url = "https://suddenvacuum.itch.io/dog-game-2017";
    sha256 = "0py4r20dmssypr1wi1bxk04c1dfknv8rwa657nc50hv200ws0vb1";
  };

  # Don't try to extract a raw binary file
  dontUnpack = true;

  # Tools required at build time
  nativeBuildInputs = [
    autoPatchelfHook
  ];

  # Libraries required at runtime by autoPatchelfHook
  buildInputs = [
    alsa-lib
    dbus
    embree
    enet
    fontconfig
    freetype
    glib
    glslang
    graphite2
    harfbuzzFull
    icu
    libdecor
    libjpeg
    libpulseaudio
    libtheora
    libwebp
    libx11
    libxcursor
    libxext
    libxinerama
    libxi
    libxkbcommon
    libxrandr
    libxrender
    mbedtls
    miniupnpc
    openxr-loader
    sdl3
    speechd-minimal
    systemdLibs
    wayland
    wslay
    zstd
    libGL
    vulkan-loader
  ];

  # Ensure dlopened graphic drivers can be found
  appendRunpaths = [
    "${lib.makeLibraryPath [ libGL vulkan-loader ]}"
  ];

  installPhase = ''
    runHook preInstall

    install -m755 -D $src $out/bin/dog-game-2017

    runHook postInstall
  '';

  meta = with lib; {
    description = "Dog Game 2017";
    homepage = "https://suddenvacuum.itch.io/dog-game-2017";
    mainProgram = "dog-game-2017";
    platforms = [ "x86_64-linux" ];
    license = licenses.mit;
  };
}
