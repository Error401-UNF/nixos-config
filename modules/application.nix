{ pkgs, ... }:

{
    # all programs with gui's
    programs.zoom-us.enable = true;
    programs.obs-studio.plugins = with pkgs.obs-studio-plugins; [
        obs-composite-blur
    ];

    environment.systemPackages = with pkgs; [
        # Programing
        vscode

        # Development and notes
        kdePackages.kate
        obsidian
        neovim


        # iso writer
        gnome-disk-utility

        # Audio and bluetooth
        blueman
        pavucontrol

        # Terminal
        kitty
        zsh

        # File Manager
        xfce.thunar

        # Display Detection and Control
        lact # AMDGPU Controller

        # Media loader
        photoqt
        mplayer
        zathura
        audacious

        # System monitor
        btop

        # Office
        libreoffice
        hunspell # spell checker

        # Browsers
        firefox
        chromium
        tor-browser

        # Music
        spotify

        # Discord:
        vesktop

        # Proton compatability
        protonplus

        #Drive visuilization
        qdirstat

        #logitech control
        solaar

        #cream api
        creaminstaller

        # zoom
        zoom-us

        # torrents :3
        qbittorrent
        protonvpn-gui

        # video recording and editing
        obs-studio
        kdePackages.kdenlive
    ];
}
