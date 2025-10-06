{ pkgs, inputs, ...}: {
  home.stateVersion = "25.05";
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

  home.packages = with pkgs; [

    inputs.caelestia-shell.packages.${pkgs.system}.default
  ];

  programs.caelestia = {
    enable = true;
    systemd = {
      enable = false; # if you prefer starting from your compositor
      target = "graphical-session.target";
      environment = [];
    };
    settings = {
      bar.status = {
        showBattery = false;
      };
      paths.wallpaperDir = "~/Images";
    };
    cli = {
      enable = true; # Also add caelestia-cli to path
      settings = {
        theme.enableGtk = false;
      };
    };
  };
}
