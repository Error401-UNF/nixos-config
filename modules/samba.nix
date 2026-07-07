{...}:
{
  services.samba = {
    enable = true;
    openFirewall = true; # Automatically configures firewall ports for Samba

    # Define your shared folders here
    settings = {
        global = {
        "workgroup" = "WORKGROUP";
        "server string" = "NixOS NAS";
        "netbios name" = "nixos-laptop";
        "security" = "user";
        "hosts allow" = "192.168.9.0/24 127.0.0.1"; # Limit access to your local subnet
        "guest account" = "nobody";
        "map to guest" = "Bad User";
        };
        "SharedFiles" = {
        "path" = "/home/aaronb/nas-share"; # Change this to the path you want to share
        "browseable" = "yes";
        "read only" = "no";
        "guest ok" = "no";
        "create mask" = "0644";
        "directory mask" = "0755";
        };
    };
  };

  #Enable WS-Discovery
  services.samba-wsdd = {
    enable = true;
    openFirewall = true;
  };
  # Enable Avahi daemon for mDNS/DNS-SD network discovery
  services.avahi = {
    enable = true;
    nssmdns4 = true; # Allows resolving local hostnames like 'nixos-server.local'
    openFirewall = true;
    publish = {
      enable = true;
      addresses = true;
      workstation = true; # Broadcasts the machine itself to the network hook
    };
  };
}
