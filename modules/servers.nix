{ pkgs, config, ... }:

{
  # Enable unfree software for steamcmd
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = [ pkgs.steamcmd ];

  systemd.services.tmodloader-server = {
    description = "tModLoader Dedicated Server";
    after = [ "network.target" ];
    wantedBy = [ "multi-user.target" ];

    serviceConfig = {
      Type = "simple";
      User = "tmodloader";
      Group = "tmodloader";
      WorkingDirectory = "/var/lib/tmodloader";
      ExecStartPre = "${pkgs.steamcmd}/bin/steamcmd +force_install_dir /var/lib/tmodloader +login anonymous +app_update 1281930 validate +quit";
      ExecStart = "/var/lib/tmodloader/start-tModLoaderServer.sh -port 7777";
      Restart = "on-failure";
    };
  };

  users.users.tmodloader = {
    isSystemUser = true;
    group = "tmodloader";
    home = "/var/lib/tmodloader";
    createHome = true;
    homeMode = "775";
  };
  users.groups.tmodloader = {};

  networking.firewall.allowedTCPPorts = [ 7777 ];
}
