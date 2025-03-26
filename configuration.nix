# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, lib, pkgs, ... }:
let
  aagl = import (builtins.fetchTarball "https://github.com/ezKEa/aagl-gtk-on-nix/archive/release-24.11.tar.gz");
in
{
  imports =
    [ # Include the results of the hardware scan.
      <nixos-hardware/framework/16-inch/7040-amd>
      ./hardware-configuration.nix
      aagl.module
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi = {
    canTouchEfiVariables = true;
  };
  boot.loader.grub =  {
    efiSupport = true;
  };
  boot.initrd.kernelModules = [ "amdgpu" ];
  boot.supportedFilesystems = [ "ntfs" ];

  # Garbage Collector
   nix.gc = {
    automatic = true;
    randomizedDelaySec = "14m";
    options = "--delete-older-than 1d";
  };

  # Send updates to github
  system.activationScripts = {
    text =
      ''
      #!/usr/bin/env bash
      GIT=${pkgs.git}/bin/git

      generation_number="$(readlink /nix/var/nix/profiles/system | grep -o "[0-9]*")"
      commit_message="Built Generation $generation_number"
      $GIT -C /etc/nixos add .
     $GIT -C /etc/nixos commit -m "$commit_message"
     $GIT -C /etc/nixos push origin master

      '';
  };

  networking.hostName = "nixos";


  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  services.automatic-timezoned.enable = true;
  services.geoclue2.geoProviderUrl = "https://api.beacondb.net/v1/geolocate";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.aaronb = {
    isNormalUser = true;
    description = "Aaron Brey";
    extraGroups = [ "networkmanager" "wheel" "vboxusers"];
    packages = with pkgs; [];
  };

  # Allow unfree packages
  nixpkgs.config = {
    allowUnfree = true;
  };



  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = [
   
    # Background Processes

    # Hyprland
    pkgs.waybar
    pkgs.dunst
    pkgs.rofi-wayland
    pkgs.networkmanagerapplet
    pkgs.hyprpaper
    pkgs.pulseaudio
    pkgs.pavucontrol
    pkgs.hyprlock
    pkgs.wl-clipboard
    pkgs.bluez
    pkgs.ntfs3g
    pkgs.udisks

    # Command line
    pkgs.kitty

    pkgs.blueman
    pkgs.xfce.thunar
    pkgs.kdePackages.kate
    pkgs.gvfs
    pkgs.xfce.thunar-volman
    pkgs.xfce.thunar-archive-plugin
    pkgs.playerctl
    pkgs.unzip
    pkgs.fanctl
    pkgs.displaylink
    pkgs.git
    pkgs.gh
    pkgs.xorg.xrandr

    # Browsers
    pkgs.firefox
    pkgs.librewolf


    # Things i actually use
    (pkgs.discord.override {
      withOpenASAR = true;
      withVencord = true;
    })
    pkgs.vscode
    pkgs.obsidian
    pkgs.spotify
    pkgs.fanctl
    pkgs.gscreenshot
    pkgs.monitor
    pkgs.pdfstudioviewer
    pkgs.github-desktop

    # Proton compatability
    pkgs.protonplus
    pkgs.git
    pkgs.yad
    pkgs.unzip
    pkgs.xdotool
    pkgs.unixtools.xxd
    pkgs.xorg.xwininfo
    pkgs.steamtinkerlaunch
    
    # Keyboard modifiication
    pkgs.usbutils
    pkgs.usbview

    # Anime Games
    pkgs.wineWowPackages.stable
    pkgs.wine64

    # Rust
    pkgs.rustup
    pkgs.cargo

    # Calender
    pkgs.gnome-calendar

  ];


  # All my programs
  
  # anime
  nix.settings = {
    substituters = [ "https://ezkea.cachix.org" ];
    trusted-public-keys = [ "ezkea.cachix.org-1:ioBmUbJTZIKsHmWWXPe1FSFbeVe+afhfgqgTSNd34eI=" ];
    experimental-features = [ "nix-command" "flakes" ];
  };
  #programs.anime-game-launcher = {
  #  enable = true;
  #  package = aagl.anime-game-launcher; # for non-flakes
  #  #package = inputs.aagl.packages.x86_64-linux.anime-game-launcher; # for flakes
  #};

  programs.honkers-railway-launcher = {
    enable = true;
    package = aagl.honkers-railway-launcher;
  };
  programs.wavey-launcher = {
    enable = true;
    package = aagl.wavey-launcher;
  };
  programs.sleepy-launcher = {
    enable = true;
    package = aagl.sleepy-launcher;
  };


  # Drivers
  services.xserver = {
    enable = true;
    videoDrivers = ["amdgpu" "displaylink" "modesetting"];
  };
  services.xserver.displayManager.sessionCommands = ''
    ${lib.getBin pkgs.xorg.xrandr}/bin/xrandr --setprovideroutputsource 2 0
  '';

  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  services.devmon.enable = true;
  security.polkit.enable = true;

  # Hardware
  hardware = {
    # gpu things
    graphics.enable = true;
    #amdgpu = {
    #  amdvlk.enable = true;
    #  opencl.enable = true;
    #  initrd.enable = true;
    #};

    # Everything else
    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
    steam-hardware.enable = true;
  };

  # hyperland
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };
  programs.turbovnc.ensureHeadlessSoftwareOpenGL = true;

  # autoLogin
  services.displayManager.autoLogin = {
    enable = true;
    user = "aaronb";
  };

  #Calender
  programs.dconf.enable = true;
  services.gnome.evolution-data-server.enable = true;
  # optional to use google/nextcloud calendar
  services.gnome.gnome-online-accounts.enable = true;
  # optional to use google/nextcloud calendar
  services.gnome.gnome-keyring.enable = true;

  # Disks
    # Thunar
  programs.thunar.plugins = with pkgs.xfce; [
    thunar-archive-plugin
    thunar-volman
  ];
  programs.xfconf.enable = true;
  programs.file-roller.enable = true;
  services.gvfs.enable = true;

  # Virtuilization
  services.udisks2.enable = true;
  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.guest.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;
  # Steam
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };

  # Fonts
  fonts = {
    enableDefaultPackages = true;
    enableGhostscriptFonts = true;
    fontconfig.cache32Bit = true;
    #fontconfig.defaultFonts.monospace = ["sansSerif" "serif"];
    packages = with pkgs; [
      font-awesome
      nerdfonts
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-emoji
      corefonts
      cantarell-fonts
    ];    
  };

  system.stateVersion = "24.11";
}
