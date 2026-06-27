{pkgs, lib, ... }:
{
    # Hardware and drivers
    hardware = {
      graphics = {
        enable = true;
        enable32Bit = true;
      };


      # Peripherals & Firmware
      bluetooth = {
        enable = true;
        powerOnBoot = true;
      };
      logitech.wireless.enable = true;
      enableAllFirmware = true;
    };

    # Display server and drivers
    services.xserver = {
      enable = true;
      videoDrivers = ["modesetting"];
      xkb = { # Keymap for X11
        layout = "us";
        variant = "";
      };
    };


    # Display manager and wayland
    services.displayManager.sddm = {
        enable = true;
        wayland.enable = true; # Enable SDDM to run on Wayland
    };



    # Power management and cpu
    powerManagement.enable = true;
    services.upower.enable = true;
    environment.systemPackages = with pkgs; [
        upower # Package for power management (used by UPower service)
    ];
    services.power-profiles-daemon.enable = true; # CPU limitations/power profiles
    hardware.cpu.intel.updateMicrocode = true;


    # Security and Authentication
    services.fprintd.enable = true; # Fingerprint reader daemon
    systemd.services.fprintd = {
        wantedBy = [ "multi-user.target" ];
        serviceConfig.Type = "simple";
    };
    security.polkit.enable = true; # Policy kit for administrative tasks



    # Automatic device mouting
    services.devmon.enable = true; # Automatic device mounting

    # Localization (Time & Language)
    services.automatic-timezoned.enable = true; # Automatic timezone setting
    services.geoclue2.enable = true;
    services.geoclue2.enableModemGPS = true;
    services.geoclue2.enableWifi = true;


    i18n.defaultLocale = "en_US.UTF-8";
    i18n.extraLocaleSettings = { # Detailed locale settings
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

    # NIX PACKAGE MANAGER
    programs.nix-ld.enable = true; # Enables running non-Nix binaries that expect standard library paths

    nix.settings = { # Caching for Hyprland-specific packages
        substituters = ["https://hyprland.cachix.org" "https://attic.xuyh0120.win/lantian" "https://noctalia.cachix.org"];
        trusted-substituters = ["https://hyprland.cachix.org"];
        trusted-public-keys = ["hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc=" "lantian:EeAUQ+W+6r7EtwnmYjeVwx5kOGEBpjlBfPlzGlTNvHc=" "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="];
    };
}
