
{ pkgs, inputs, ...}: {
  home.stateVersion = "24.11";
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
      WantedBy = [ "desktop.target" ]; # Changed this
    };
  };

  programs.bash = {
    enable = true;
    bashrcExtra = ''
      . ~/oldbashrc/.bashrc
    '';
  };
  home.packages = [ pkgs.atool pkgs.httpie ];
}
