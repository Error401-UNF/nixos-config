{
        description = "Dog Game 2017";

        inputs = {
                nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
        };

        outputs = {self, nixpkgs, ... }:
        let
        # No Darwin support fuck you
                system = "x86_64-linux";
                pkgs = nixpkgs.legacyPackages.${system};
        in {
        packages.${system}.default = pkgs.callPackage (
{
lib,
stdenvNoCC,
autoPatchelfHook,
nix-update-script,

# ELF libs
freetype,
alsa-lib,
libpulseaudio,
dbus,
speechd-minimal,
glib,
libxkbcommon,
systemdLibs,
sdl3,
libxcursor,
libxinerama,
libxext,
libxrandr,
libxrender,
libx11,
libxi,
libdecor,
wayland,
glslang,
graphite2,
icu,
harfbuzzFull,
enet,
zstd,
libtheora,
libwebp,
libjpeg,
mbedtls,
wslay,
miniupnpc,
embree,
openxr-loader,
fontconfig,
requireFile
}:
stdenvNoCC.mkDerivation rec {
        name = "dog-game-2017";
        version = "v1.0.0";

        src = requireFile {
                name = "dog-game-2017-v1.0.0.x86_64";
                url = "https://suddenvacuum.itch.io/dog-game-2017";
                sha256 = "0py4r20dmssypr1wi1bxk04c1dfknv8rwa657nc50hv200ws0vb1";
        };

        unpackPhase = ''
        runHook preUnpack

        cp $src sourceFile

        runHook postUnpack
        '';

        nativeBuildInputs =
        [
                autoPatchelfHook

                freetype
                alsa-lib
                libpulseaudio
                dbus
                speechd-minimal
                glib
                libxkbcommon
                systemdLibs
                sdl3
                libxcursor
                libxinerama
                libxext
                libxrandr
                libxrender
                libx11
                libxi
                libdecor
                wayland
                glslang
                graphite2
                icu
                harfbuzzFull
                enet
                zstd
                libtheora
                libwebp
                libjpeg
                mbedtls
                wslay
                miniupnpc
                embree
                openxr-loader
                fontconfig
        ];

        installPhase = ''
        runHook preInstall

        install -m755 -D sourceFile $out/bin/dog-game-2017

        runHook postInstall
        '';

passthru.updateScript = nix-update-script { };
}) {};
};
}
