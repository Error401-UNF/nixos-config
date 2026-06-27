{pkgs, ... }:
{
    # background options
    # Thunar plugin connecting
    programs.thunar.plugins = with pkgs; [
        thunar-archive-plugin
        thunar-volman
    ];

    # disk mangment progrems
    services.udisks2.enable = true;

    # allow for non nixed packages/programs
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

        # Hyprland
        wayland
        wayland-protocols
        hyprshot
        hypridle
        hyprcursor
        hyprlauncher

        # Idle Inhibitors
        wljoywake
        wayland-pipewire-idle-inhibit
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
        mangohud

        # Persona modding
        #vkd3d-proton

        # acer hub nonsense
        fwupd
        wlr-randr

        # vpn
        wireguard-tools

        # anime
        ani-cli
    ];
}
