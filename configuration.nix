# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, lib, pkgs, ... }:
let
  aagl = import (builtins.fetchTarball "https://github.com/ezKEa/aagl-gtk-on-nix/archive/release-24.11.tar.gz");
  krisp-patcher =
    pkgs.writers.writePython3Bin "krisp-patcher"
      {
        libraries = with pkgs.python3Packages; [
          capstone
          pyelftools
        ];
        flakeIgnore = [
          "E501" # line too long (82 > 79 characters)
          "F403" # 'from module import *' used; unable to detect undefined names
          "F405" # name may be undefined, or defined from star imports: module
        ];
      }
      (
        builtins.readFile (
          pkgs.fetchurl {
            url = "https://pastebin.com/raw/8tQDsMVd";
            sha256 = "sha256-IdXv0MfRG1/1pAAwHLS2+1NESFEz2uXrbSdvU9OvdJ8=";
          }
        )
      );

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
  boot.growPartition = true;
  boot.initrd.kernelModules = [ "amdgpu" ];
  boot.supportedFilesystems = [ "ntfs" ];

  # Garbage Collector
   nix.gc = {
    automatic = true;
    randomizedDelaySec = "14m";
    options = "--delete-older-than 1d";
  };

  # Send updates to github



  networking.hostName = "nixos";


  # Enable networking
  networking.networkmanager.enable = true;
  #networking.wireless.enable = true;
  #networking.networkmanager.unmanaged = ["Wired"];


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
  environment.systemPackages = with pkgs; [

    # Background Processes

    # Hyprland
    waybar
    dunst
    rofi-wayland
    #pkgs.networkmanagerapplet
    hyprpaper
    pulseaudio
    pavucontrol
    hyprlock
    bluez
    #pkgs.ntfs3g
    #pkgs.udisks

    # Terminal Emulator
    kitty
    lolcat
    neofetch

    # Bluetooth
    blueman

    # File Manager
    xfce.thunar
    xfce.thunar-volman
    xfce.thunar-archive-plugin
    #pkgs.gvfs
    unzip

    # File Editors
    kdePackages.kate
    obsidian

    # Audio Contol
    playerctl
    spotify

    # Github
    github-desktop
    git
    gh

    # Display Detection and Control
    xorg.xrandr
    brillo
    pkgs.lact # AMDGPU Controller

    # Media loader
    photoqt
    pdfstudioviewer

    # System monitor
    monitor

    # Browsers
    firefox

    # Discord
    (discord.override {
      withVencord = true;
    })
    krisp-patcher

    # Vscode
    vscode
    vscode.fhs
    vscode-extensions.rust-lang.rust-analyzer

    # Office
    libreoffice
    hunspell

    # Screenshot util
    gscreenshot

    # fingerprint
    fprintd

    # School Required system
    slack

    # Proton compatability
    protonplus
    yad
    xdotool
    unixtools.xxd
    xorg.xwininfo
    steamtinkerlaunch

    # Anime Games
    wineWowPackages.stable
    wine64

    # Rust
    rustup
    cargo

    # R
    rstudio
    R

    # Calender
    gnome-calendar

  ];


  # All my programs

  # anime
  nix.settings = {
    #substituters = [ "https://ezkea.cachix.org" ];
    #trusted-public-keys = [ "ezkea.cachix.org-1:ioBmUbJTZIKsHmWWXPe1FSFbeVe+afhfgqgTSNd34eI=" ];
    experimental-features = [ "nix-command" "flakes" ];
  };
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
  environment.variables = {
    GSK_RENDERER = "opengl";
};


  # Drivers
  services.xserver = {
    enable = true;
    videoDrivers = ["amdgpu" "displaylink" "modesetting"];
  };
  #services.xserver.displayManager.sessionCommands = ''
  #  ${lib.getBin pkgs.xorg.xrandr}/bin/xrandr --setprovideroutputsource 2 0
  #'';

  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  services.devmon.enable = true;
  security.polkit.enable = true;
  #environment.sessionVariables.NIXOS_OZONE_WL = "1";

  # Hardware
  hardware = {
    # gpu things
    graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = [pkgs.amdvlk];
    };

    amdgpu = {
      amdvlk = {
        enable = true;
        support32Bit.enable = true;
      };
      initrd.enable = true;
      opencl.enable = true;
    };

    # Everything else
    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
    steam-hardware.enable = true;
  };

  # cpu limitations
  services.power-profiles-daemon.enable = false;
  services.tlp = {
    enable = true;
    settings = {
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

      CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";

      CPU_MIN_PERF_ON_AC = 0;
      CPU_MAX_PERF_ON_AC = 100;
      CPU_MIN_PERF_ON_BAT = 0;
      CPU_MAX_PERF_ON_BAT = 20;

      CPU_BOOST_ON_AC=1;
      CPU_BOOST_ON_BAT=0;
    };
  };

  # Screen brightness
  #programs.light.enable = true;

  # fingerprint
  services.fprintd.enable = true;
  systemd.services.fprintd = {
    wantedBy = [ "multi-user.target" ];
    serviceConfig.Type = "simple";
  };

  # injecting lactd into amd gpu
  systemd.packages = with pkgs; [ lact ];
  systemd.services.lactd.wantedBy = ["multi-user.target"];

  # hyperland
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  # Firefox opengl fix
  programs.turbovnc.ensureHeadlessSoftwareOpenGL = true;


  # autoLogin
  services.displayManager.autoLogin = {
    enable = true;
    user = "aaronb";
  };

  #Calender
  programs.dconf.enable = true;
  services.gnome.evolution-data-server.enable = true;
  services.gnome.gnome-online-accounts.enable = true;
  services.gnome.gnome-keyring.enable = true;

  # Thunar plugin connecting
  programs.thunar.plugins = with pkgs.xfce; [
    thunar-archive-plugin
    thunar-volman
  ];

  # disk mangment progrems
  #programs.xfconf.enable = true;
  programs.file-roller.enable = true;
  services.gvfs.enable = true;
  services.udisks2.enable = true;

  # Virtuilization
  #virtualisation.virtualbox.host.enable = true;
  #virtualisation.virtualbox.guest.enable = true;
  #virtualisation.virtualbox.host.enableExtensionPack = true;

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
