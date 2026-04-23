{ pkgs, ... }:

{
    # all programs with gui's
    #programs.zoom-us.enable = true;

    programs.firefox = {
      enable = true;
      package = pkgs.firefox.override {
        cfg = {
          # Enables native Wayland support, necessary for Hyprland/VAAPI
          enableWayland = true;
          # Enables VAAPI support for video decoding
          vaapiSupport = true;
          # Ensures the correct VAAPI driver is used for newer hardware
          commandLineSupport = true;
        };
      };
    };

    environment.systemPackages = with pkgs; [
        # Programing
        #vscode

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

        # Browsers
        firefox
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

        #cream api
        creaminstaller

        # torrents :3
        qbittorrent

        # video recording and editing
        obs-studio
        kdePackages.kdenlive
    ];
}
