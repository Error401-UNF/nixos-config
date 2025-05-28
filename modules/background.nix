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


    # Firefox opengl fix
    programs.turbovnc.ensureHeadlessSoftwareOpenGL = true;

    # set up keyring
    services.gnome.gnome-keyring.enable = true;
    security.pam.services.sddm.enableGnomeKeyring = true;

    # all non-gui packages
    environment.systemPackages = with pkgs; [
        # Background Processes
        nil

        # Languages
        python3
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
        pulseaudio
        playerctl
        bluez

        # Terminal
        lolcat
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
        xorg.xrandr
        brillo

        # Proton compatability
        yad
        xdotool
        unixtools.xxd
        xorg.xwininfo
        mangohud

        # Persona modding
        vkd3d

        # Wine things
        wineWowPackages.stable
        winetricks
        protontricks

        # Making discord rpc work
        arrpc
    ];
}
