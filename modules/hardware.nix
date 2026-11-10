{pkgs, ... }:
{
    # Hardware and drivers
    hardware = {
      graphics = {
        enable = true;
        enable32Bit = true;
        extraPackages = with pkgs; [
            vkd3d
            rocmPackages.clr.icd
            mesa.opencl
          ];
      };

      amdgpu = {
        overdrive.enable = false;
        initrd.enable = true;
        opencl.enable = true;
      };

      # Peripherals & Firmware
      bluetooth = {
        enable = true;
        powerOnBoot = true;
      };
      steam-hardware.enable = true;
      logitech.wireless.enable = false;
      xpadneo.enable = true;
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

    # controler
    hardware.uinput.enable = true;
    services.udev.packages = with pkgs; [
      game-devices-udev-rules
    ];


    # network
    services.gvfs = {
      enable = true;
      package = pkgs.lib.mkForce pkgs.gnome.gvfs;
    };

    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };
    services.resolved.enable = true;
    networking.nameservers = ["1.1.1.1" "8.8.8.8"];



    # Power management and cpu
    powerManagement.enable = true;
    services.upower.enable = true;
    environment.systemPackages = with pkgs; [
        upower # power management
        samba # network share
        vulkan-tools
        clinfo
    ];
    services.power-profiles-daemon.enable = true; # CPU limitations/power profiles


    # Security and Authentication
    services.fprintd.enable = true;
    security.polkit.enable = true;
    # turn fngerprint to non blocking for login and greetd
    security.pam.services.login.fprintAuth = false;
    security.pam.services.greetd.fprintAuth = true;

    # Printing
    services.printing.enable = true;
    services.printing.drivers = [ pkgs.canon-cups-ufr2 pkgs.gutenprint ];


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
        SDL_JOYSTICK_HIDAPI = "0";
        ELECTRON_OZONE_PLATFORM_HINT = "wayland";
        #XCURSOR_PATH = lib.mkForce "$HOME/.icons";
    };

    # Localization (Time & Language)
    time.timeZone = "America/New_York"; #"America/Chicago";
#    services.automatic-timezoned.enable = true; # Automatic timezone setting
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
        substituters = ["https://hyprland.cachix.org" "https://nix-community.cachix.org" "https://cache.xinux.uz" "https://noctalia.cachix.org"];
        trusted-substituters = ["https://hyprland.cachix.org"];
        trusted-public-keys = ["hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc=" "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="  "cache.xinux.uz:BXCrtqejFjWzWEB9YuGB7X2MV4ttBur1N8BkwQRdH+0=" "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="];
    };
}
