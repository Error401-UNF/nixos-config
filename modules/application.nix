{ pkgs, ... }:

{
    # all programs with gui's
    programs.zoom-us.enable = true;
    programs.obs-studio.plugins = with pkgs.obs-studio-plugins; [
        obs-composite-blur
    ];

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
        freetube
        tor-browser

        # Music
        spotify

        # Discord
        vesktop

        # Proton compatability
        protonplus

        #Drive visuilization
        qdirstat

        #logitech control
        solaar

        # launchers
        prismlauncher
        heroic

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

        # virtual box
        virtualbox

        # ai
        #inputs.nixpkgs-stable.legacyPackages.${system}.gpt4all
    ];
}
