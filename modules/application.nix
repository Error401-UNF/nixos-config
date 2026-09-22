{ pkgs, ... }:

{
    # all programs with gui's
    xdg.mime.defaultApplications = {
      "text/html" = "waterfox.desktop";
      "x-scheme-handler/http" = "waterfox.desktop";
      "x-scheme-handler/https" = "waterfox.desktop";
    };


    environment.systemPackages = with pkgs; [
        # Development and notes
        kdePackages.kate
        obsidian

        # iso writer
        gnome-disk-utility

        # Audio and bluetooth
        blueman
        pavucontrol

        # Terminal
        kitty
        zsh

        # File Manager
        thunar

        # Media loader
        image-roll
        cine
        zathura
        audacious

        # System monitor
        btop

        # Music
        spotify

        # Discord
        vesktop

        #Drive visuilization
        qdirstat

        # launchers
        prismlauncher
    ];
}
