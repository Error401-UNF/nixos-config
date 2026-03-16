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
    package = pkgs.runCommand "cafealt-cursor-64px" {
      nativeBuildInputs = [
        pkgs.xcur2png
        pkgs.xorg.xcursorgen
        pkgs.gnused
        pkgs.coreutils
        pkgs.imagemagick # Added for physical upscaling
      ];
    } ''
      mkdir -p $out/share/icons/cafealt/cursors
      SRC_DIR=${./.icons/cafealt}

      cp $SRC_DIR/index.theme $out/share/icons/cafealt/

      for cursor in $SRC_DIR/cursors/*; do
        filename=$(basename "$cursor")
        mkdir -p "work_$filename"
        cd "work_$filename"

        # 1. Deconstruct
        xcur2png -n "$cursor"

        if [ -f "$filename.conf" ]; then
          # 2. Physically upscale the PNGs to 64px
          # This uses point-sampling (nearest neighbor) to keep the pixel art look
          for png in *.png; do
            magick "$png" -scale 64x64 "$png"
          done

          # 3. Update the config file to reflect the new 64px size
          sed -i 's/^32/64/' "$filename.conf"

          # 4. Reconstruct the binary
          xcursorgen "$filename.conf" "$out/share/icons/cafealt/cursors/$filename"
        else
          cp -P "$cursor" "$out/share/icons/cafealt/cursors/$filename"
        fi
        cd ..
      done
    '';
  };
}
