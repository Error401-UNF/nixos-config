{pkgs, lib, ... }:
{
    # Hardware and drivers
    hardware = {
      graphics = {
        enable = true;
        enable32Bit = true;
        extraPackages = [pkgs.vkd3d];
      };

      amdgpu = {
        overdrive.enable = true;
        initrd.enable = true;
        opencl.enable = true;
      };


      # Peripherals & Firmware
      bluetooth = {
        enable = true;
        powerOnBoot = true;
      };
      steam-hardware.enable = true;
      logitech.wireless.enable = true;
      enableAllFirmware = true;
    };

    # Display server and drivers
    services.xserver = {
      enable = true;
      videoDrivers = ["amdgpu" "modesetting"];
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

    # network discovery
    services.gvfs = {
      enable = true;
      package = pkgs.lib.mkForce pkgs.gnome.gvfs;
    };

    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };



    # Power management and cpu
    powerManagement.enable = true;
    services.upower.enable = true;
    environment.systemPackages = with pkgs; [
        upower # power management
        samba # network share
    ];
    services.power-profiles-daemon.enable = true; # CPU limitations/power profiles


    # Fan control
    services.fw-fanctrl = {
      enable = true;
      # You can choose a default strategy like "lazy", "medium", "aggressive"
      config = {
        default_strategy = "aggressive";
        strategies = {
          "aggressive" = {
            # Define fan speed percentages based on CPU temperature steps
            fan_speed = [ 0 15 30 50 75 100 100 ];
            temp_matrix = [ 0 45 55 65 75 85 90 ];
          };
        };
      };
    };
    boot.kernelModules = [ "cros_ec" "cros_ec_lpcs" ];


    # Security and Authentication
    services.fprintd.enable = true; # Fingerprint reader daemon
    systemd.services.fprintd = {
        wantedBy = [ "multi-user.target" ];
        serviceConfig.Type = "simple";
    };
    security.polkit.enable = true; # Policy kit for administrative tasks


    # Printing
    /*
    services.printing.enable = true;
    services.printing.drivers = [ pkgs.canon-cups-ufr2 pkgs.gutenprint ];
    services.avahi = { # For network printing discovery (mDNS/Bonjour)
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
    };
    */


    # Automatic device mouting
    services.devmon.enable = true; # Automatic device mounting

    fileSystems."/run/media/aaronb/Game-dir" = {
      device = "UUID=dd6c0037-7053-4d80-8ba2-7b6e4fc08f1e";
      fsType = "ext4";
      options = [
        "defaults"
        "nofail"
        "exec"
      ];
    };


    # Environment Variables

    environment.sessionVariables = {
        # Sets the default Vulkan ICD to AMDVLK.
        # uncomment for clare if its not fixed
        # VK_ICD_FILENAMES = "${pkgs.amdvlk}/share/vulkan/icd.d/amd_icd64.json";
        MOZ_ENABLE_WAYLAND = "1";
        LIBVA_DRIVER_NAME = "radeonsi";
        NIXOS_OZONE_WL = "1";
        ELECTRON_OZONE_PLATFORM_HINT = "wayland";
        #XCURSOR_PATH = lib.mkForce "$HOME/.icons";
    };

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
