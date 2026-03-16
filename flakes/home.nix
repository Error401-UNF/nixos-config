{ pkgs, ...}: {
  home.stateVersion = "25.11";
  home.username = "aaronb";
  home.homeDirectory = "/home/aaronb";

  systemd.user.services.home-manager = {
    Unit = {
      Description = "Home Manager environment activation";
      After = [ "graphical-session.target" ]; # Keep this
    };
    Service = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${pkgs.home-manager}/bin/home-manager switch";
    };
    Install = {
      WantedBy = [ "desktop.target" ];
    };
  };
  gtk = {
    enable = true;
    cursorTheme = {
      name = "cafealt";
      size = 64;
    };
  };
  programs.bash = {
    enable = true;
    bashrcExtra = ''
      . ~/oldbashrc/.bashrc
    '';
  };

  home.pointerCursor = {
    gtk.enable = true;
    x11.enable = true;
    name = "cafealt";
    size = 64;
    package = pkgs.runCommand "cafealt-cursor" {
    nativeBuildInputs = [
      pkgs.xcur2png
      pkgs.xorg.xcursorgen
      pkgs.gnused
      pkgs.coreutils
      pkgs.imagemagick
    ];
  } ''
    mkdir -p $out/share/icons/cafealt/cursors
    SRC_DIR=${./.icons/cafealt}

    cp $SRC_DIR/index.theme $out/share/icons/cafealt/

    for cursor in $(find $SRC_DIR/cursors -maxdepth 1 -type f); do
      filename=$(basename "$cursor")
      mkdir -p "work_$filename"
      cd "work_$filename"
      ${pkgs.xcur2png}/bin/xcur2png "$cursor" -d .
      if [ -f "$filename.conf" ]; then
        for png in *.png; do
          magick "$png" -scale 40x40 "$png"
        done
        sed -i 's/^[0-9]\+/40/' "$filename.conf"
        xcursorgen "$filename.conf" "$out/share/icons/cafealt/cursors/$filename"
      else
        cp -P "$cursor" "$out/share/icons/cafealt/cursors/$filename"
      fi
      cd ..
    done
  '';
  };
}
