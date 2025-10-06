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
        rstudio

        # Development and notes
        kdePackages.kate
        obsidian
        neovim

        # Waybar
        waybar

        # Audio and bluetooth
        blueman
        pavucontrol

        # Terminal
        kitty

        # File Manager
        xfce.thunar

        # Github
        github-desktop

        # Display Detection and Control
        lact # AMDGPU Controller

        # Media loader
        photoqt
        zathura

        # System monitor
        btop

        # Office
        libreoffice
        hunspell

        # Browsers
        firefox
        chromium
        tor-browser

        # Music
        spotify
        audacious

        # Discord
        (discord-ptb.override {
            withVencord = true;
        })
        vesktop

        # Proton compatability
        protonplus
        bottles

        #Drive visuilization
        qdirstat
        gnome-disk-utility

        #nm-applet
        networkmanagerapplet

        #logitech control
        solaar

        #cream api
        creaminstaller

        zoom-us
        qbittorrent
        protonvpn-gui
        obs-studio
        mplayer
        kdePackages.kdenlive
    ];
}
