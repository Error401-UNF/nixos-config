{ pkgs, ... }:

{
    environment.systemPackages = with pkgs; [
        # vnc viewer
        tigervnc
        xinit
        xorg.xorgserver
    ];

    services.vnc.servers = {
        laptop-remote = {
        enable = true;
        package = pkgs.tigervnc;

        # Tell TigerVNC to run on top of a virtual monitor (Xvfb)
        # Set your preferred virtual display resolution and color depth here
        serverArgs = [ "-geometry 1920x1080" "-depth 24" ];
        };
    };
    services.xserver.displayManager.sessionCommands = ''
        exec Hyprland
    '';
    networking.firewall.allowedTCPPorts = [ 5901 ];
}
