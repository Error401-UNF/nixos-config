{ pkgs, config, ... }:

{
    # all programs with gui's
    programs.anime-games-launcher.enable = true;
    environment.shellAliases = {
      anime-games-launcher = "WINEDLLOVERRIDES=\"d3d11,dxgi=n,b\" steam-run ${config.programs.anime-games-launcher.package}/bin/anime-games-launcher";
    };
    services.lact.enable = true;

    xdg.mime.defaultApplications = {
      "text/html" = [ "waterfox.desktop" ];
      "text/xml" = [ "waterfox.desktop" ];
      "application/xhtml+xml" = [ "waterfox.desktop" ];
      "x-scheme-handler/http" = [ "waterfox.desktop" ];
      "x-scheme-handler/https" = [ "waterfox.desktop" ];
      "inode/directory" = "thunar.desktop";
    };

    environment.systemPackages = with pkgs; [
        # Programing
        steam

        # Development and notes
        kdePackages.kate
        (obsidian.override { electron = pkgs.electron_44; })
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


        #Drive visuilization
        qdirstat

        #logitech control
        #solaar
        discord
#         (discord.override {
#           withVencord = true;
#         })

        # launchers
        prismlauncher

        # torrents :3
        qbittorrent

        # video recording and editing
        obs-studio
        kdePackages.kdenlive
        ryubing

        # vnc viewer
        tigervnc
    ];
}
