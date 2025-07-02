{pkgs, ... }:
{
    # background options
    # Thunar plugin connecting
    programs.thunar.plugins = with pkgs.xfce; [
        thunar-archive-plugin
        thunar-volman
    ];

    # disk mangment progrems
    programs.file-roller.enable = true;
    services.gvfs.enable = true;
    services.udisks2.enable = true;

    services.flatpak.enable = true;

    # Firefox opengl fix
    programs.turbovnc.ensureHeadlessSoftwareOpenGL = true;

    # set up keyring
    services.gnome.gnome-keyring.enable = true;
    security.pam.services.sddm.enableGnomeKeyring = true;

    # pulseaudio
    nixpkgs.config.pulseaudio = true;

    # all non-gui packages
    environment.systemPackages = with pkgs; [
        # Background Processes
        nil

        # Languages
        python3
        python3.pkgs.requests
        gcc
        vscode-extensions.rust-lang.rust-analyzer
        rustup
        cargo
        R

        # Making egui run
        libxkbcommon
        libGL

        # Hyprland
        dunst
        rofi-wayland
        wayland
        wayland-protocols
        hyprpaper
        hyprlock
        fprintd
        hyprshot


        # Audio and bluetooth
        pulseaudioFull
        playerctl
        bluez

        # Terminal
        dotacat
        neofetch

        # Home-Manager
        home-manager

        # File Manager
        xfce.thunar-volman
        xfce.thunar-archive-plugin
        unzip

        # Github
        git
        gh

        # Display Detection and Control
        xorg.libXrandr
        xorg.xrandr
        brillo

        # Proton compatability
        yad
        xdotool
        unixtools.xxd
        xorg.xwininfo
        mangohud

        # Persona modding
        vkd3d-proton

        # Wine things
        wineWowPackages.stable
        wineWowPackages.waylandFull
        winetricks

        gst_all_1.gstreamer
        gst_all_1.gst-plugins-base
        gst_all_1.gst-plugins-good
        gst_all_1.gst-plugins-ugly
        gst_all_1.gst-plugins-bad


    ];
}
