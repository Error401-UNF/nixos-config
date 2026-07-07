{ pkgs, ... }:

{
    environment.systemPackages = with pkgs; [
        # vnc viewer
        tigervnc
        xinit
        xorgserver
    ];
    programs.wayvnc.enable = true;

    networking.firewall.allowedTCPPorts = [ 5901 ];
}
