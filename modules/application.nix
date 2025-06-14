{ pkgs, ... }:

{
    # all programs with gui's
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
        pdfstudioviewer

        # System monitor
        btop

        # Office
        libreoffice
        hunspell

        # Browsers
        firefox

        # Music
        spotify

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

        #nm-applet
        networkmanagerapplet

        #logitech control
        solaar
    ];
}
