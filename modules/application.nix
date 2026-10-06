{ pkgs, config, ... }:

{
    # all programs with gui's
    xdg.mime.defaultApplications = {
      "text/html" = "waterfox.desktop";
      "x-scheme-handler/http" = "waterfox.desktop";
      "x-scheme-handler/https" = "waterfox.desktop";
      "inode/directory" = "thunar.desktop";
      "x-scheme-handler/file" = "thunar.desktop";
    };
    programs.anime-games-launcher.enable = true;
    environment.shellAliases = {
      anime-games-launcher = "WINEDLLOVERRIDES=\"d3d11,dxgi=n,b\" steam-run ${config.programs.anime-games-launcher.package}/bin/anime-games-launcher";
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
        pcmanfm-qt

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

        # video recording and editing
        obs-studio
        kdePackages.kdenlive
        ryubing

        # archipelago
        archipelago

        # vnc viewer
        tigervnc
    ];
}
