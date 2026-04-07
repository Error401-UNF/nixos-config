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
}
