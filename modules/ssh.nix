{pkgs, ...}:{
  programs.ssh.extraConfig = ''
  Host enchantedSlate
    HostName enchantedSlate.brothers.thetachi
    Port 44106
    User andiurne
  '';
# Server Configuration
services.openssh = {
  enable = true;
  openFirewall = true;
  ports = [
    44106
  ];
  settings = {
    PasswordAuthentication = false;
    KbdInteractiveAuthentication = false;
    PermitRootLogin = "no";
    AllowUsers = [ "andiurne" ];
    MaxAuthTries = 3;
    PerSourcePenalties = "crash:3600s authfail:3600s max:86400s";
  };
};

}
