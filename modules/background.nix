{pkgs, ... }:
{
    # background options
    # Thunar plugin connecting
    programs.thunar.plugins = with pkgs; [
        thunar-archive-plugin
        thunar-volman
        thunar-shares-plugin
    ];

    # grabing samba files
    services.avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
    };
    services.gvfs = {
        enable = true;
        package = pkgs.gnome.gvfs;
    };
    services.tailscale.enable = true;

    # Thunar things
    services.udisks2.enable = true;
    programs.dconf.enable = true;
    xdg.portal = {
        enable = true;
        extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    };
    virtualisation.docker.enable = true;


    services.dbus.packages = with pkgs; [
        xfconf
        thunar
    ];

    # allow for non nixed packages/programs
    services.flatpak.enable = true;
    programs.nix-ld.enable = true;

    # pulseaudio
    nixpkgs.config.pulseaudio = true;

    # all non-gui packages
    environment.systemPackages = with pkgs; [
        # Background Processes
        nil
        udisks
        jq
        tree
        zip
        direnv
        killall
        openssl
        docker
        discord-rpc
        appimage-run
        glib
        glibc
        nix-index
        python3

        # capri
        electron_45
        llama-cpp-vulkan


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
        tumbler
        gnome-themes-extra
        adwaita-icon-theme
        file-roller
        unzip
        cifs-utils
        samba
        xfconf

        # Git
        git

        # Display Detection and Control
        wl-mirror

        # Games
        mangohud
        gamemode
        vkd3d-proton
        protontricks

        # acer hub nonsense
        fwupd
        wlr-randr

        # vpn
        wireguard-tools

        # anime
        ani-cli
        jellyfin-ffmpeg
        tailscale

        # brightness
        ddcutil
    ];
}
