{ pkgs, ... }:

{
    # all programs with gui's
    xdg.mime.defaultApplications = {
      "text/html" = "waterfox.desktop";
      "x-scheme-handler/http" = "waterfox.desktop";
      "x-scheme-handler/https" = "waterfox.desktop";
      "inode/directory" = "thunar.desktop";
      "x-scheme-handler/file" = "thunar.desktop";
    };


    environment.systemPackages = with pkgs; [
        # Programing
        steam

        # Development and notes
        kdePackages.kate
        obsidian
        drawy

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

        # Display Detection and Control
        lact # AMDGPU Controller

        # Media loader
        image-roll
        cine
        zathura
        audacious
        pdf4qt

        # System monitor
        btop

        # Browsers
        tor-browser

        # Music
        spotify

        # Discord
        vesktop

        #Drive visuilization
        qdirstat

        #logitech control
        solaar

        # launchers
        prismlauncher

        # torrents :3
        qbittorrent
        ryubing

        # video recording and editing
        obs-studio
        kdePackages.kdenlive

        # archipelago
        archipelago

        # vnc viewer
        tigervnc
    ];
}
