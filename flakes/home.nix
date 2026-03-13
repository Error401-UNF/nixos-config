{ pkgs, ...}: {
  home.stateVersion = "25.11";
  home.username = "aaronb";
  home.homeDirectory = builtins.getEnv "HOME";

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
    # This points Nix to your local folder and "installs" it
    package = pkgs.runCommand "local-cursor-theme" {} ''
      mkdir -p $out/share/icons/cafealt
      cp -r /home/aaronb/.icons/cafealt/* $out/share/icons/cafealt/
    '';
}
