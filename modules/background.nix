{pkgs, ... }:
{
    # background options
    # Thunar plugin connecting
    programs.thunar.plugins = with pkgs.xfce; [
        thunar-archive-plugin
        thunar-volman
    ];

    # disk mangment progrems
    services.gvfs.enable = true;
    services.tumbler.enable = true;
    services.udisks2.enable = true;

    programs.xfconf.enable = true;
    networking.firewall.checkReversePath = "loose";
    environment.variables.ARRPC_EXTERNAL = "/home/aaronb/.config/arrpc/custom_games.json";


    xdg.portal = {
        enable = true;
        config.common.default = "*";
        extraPortals = [ pkgs. xdg-desktop-portal-gtk ];
    };


    services.flatpak.enable = true;

    # Firefox opengl fix
    programs.turbovnc.ensureHeadlessSoftwareOpenGL = true;
    services.picom.vSync = true;

    # pulseaudio
    nixpkgs.config.pulseaudio = true;

    # all non-gui packages
    environment.systemPackages = with pkgs; [
        # Background Processes
        nil
        arrpc
        udisks
        zip

        # desktop portals to unsandbox items
        xdg-desktop-portal-gtk

        # Languages
        python3
        gcc
        vscode-extensions.rust-lang.rust-analyzer
        rustup
        cargo

        # Hyprland
        dunst
        rofi
        wayland
        wayland-protocols
        fprintd
        hyprshot
        hypridle
        hyprcursor

        # Idle Inhibitors
        wljoywake
        wlinhibit

        # Audio and bluetooth
        pulseaudioFull
        playerctl
        bluez

        # Terminal
        dotacat
        fastfetch

        # Home-Manager
        home-manager

        # kando
        kando

        # File Manager
        xfce.thunar-volman
        xfce.thunar-archive-plugin
        file-roller
        unzip

        # Github
        git
        gh

        # Display Detection and Control
        xorg.xrandr

        # Proton compatability
        yad
        xdotool
        unixtools.xxd
        xorg.xwininfo
        mangohud

        # Persona modding
        vkd3d-proton
        terraria-server

        # acer hub nonsense
        fwupd
        wlr-randr

        # dev environments
        direnv

        # spotify
        spicetify-cli
        sptlrx

        # vpn
        wireguard-tools

        # anime
        ani-cli

    ];
}
