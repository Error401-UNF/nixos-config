{pkgs, ... }:
{
    # background options
    # Thunar plugin connecting
    programs.thunar.plugins = with pkgs; [
        thunar-archive-plugin
        thunar-volman
    ];

    # disk mangment progrems
    services.gvfs.enable = true;
    services.tumbler.enable = true;
    services.udisks2.enable = true;

    programs.xfconf.enable = true;
    networking.firewall.checkReversePath = "loose";

    xdg.portal = {
        enable = true;
        config.common.default = "*";
        extraPortals = [ pkgs. xdg-desktop-portal-gtk ];
    };
    services.flatpak.enable = true;

    # pulseaudio
    nixpkgs.config.pulseaudio = true;

    # all non-gui packages
    environment.systemPackages = with pkgs; [
        # Background Processes
        nil
        udisks
        zip
        openssl

        # desktop portals to unsandbox items
        xdg-desktop-portal-gtk

        # Hyprland
        dunst
        rofi
        wayland
        wayland-protocols
        fprintd
        hyprshot
        hypridle
        hyprcursor
        hyprlauncher

        # Idle Inhibitors
        wljoywake
        wlinhibit

        # Audio and bluetooth
        pulseaudioFull
        playerctl
        bluez

        # Terminal
        dotacat
        fish
        fastfetch

        # File Manager
        thunar-volman
        thunar-archive-plugin
        file-roller
        unzip

        # Git
        git

        # Display Detection and Control
        xrandr

        # Proton compatability
        #yad
        #xdotool


        #xwininfo
        mangohud

        # Persona modding
        vkd3d-proton

        # acer hub nonsense
        fwupd
        wlr-randr

        # dev environments
        #direnv

        # spotify
        #spicetify-cli

        # vpn
        wireguard-tools

        # anime
        ani-cli
    ];
}
