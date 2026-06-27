{...}:
{
  services.samba = {
    enable = true;
    securityType = "user";
    openFirewall = true; # Automatically configures firewall ports for Samba

    # Define your shared folders here
    settings = {
        global = {
        "workgroup" = "WORKGROUP";
        "server string" = "NixOS NAS";
        "netbios name" = "nixos-laptop";
        "security" = "user";
        "hosts allow" = "192.168.1.0/24 127.0.0.1"; # Limit access to your local subnet
        "guest account" = "nobody";
        "map to guest" = "Bad User";
        };
        "SharedFiles" = {
        "path" = "/home/aaronb/nas-share"; # Change this to the path you want to share
        "browseable" = "yes";
        "read only" = "no";
        "guest ok" = "no"; # Set to "yes" if you want anyone on the Wi-Fi to access it without a password
        "create mask" = "0644";
        "directory mask" = "0755";
        };
    };
    };

    # Enable WS-Discovery to make the NAS show up automatically in file managers (like Windows Explorer or Finder)
    services.samba-wsdd = {
    enable = true;
    openFirewall = true;
    };
}
