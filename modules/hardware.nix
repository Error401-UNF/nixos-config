{pkgs, ... }:
{
    # Hardware
    hardware = {
        # gpu things
        graphics = {
            enable = true;
            enable32Bit = true;
            extraPackages = [pkgs.amdvlk pkgs.vkd3d];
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
        logitech.wireless.enable = true;
        enableAllFirmware = true;
    };

    # environment
    environment.sessionVariables = {
        #DRI_PRIME = "1";
        VK_ICD_FILENAMES = "${pkgs.amdvlk}/share/vulkan/icd.d/amd_icd64.json";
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

    # fingerprint
    services.fprintd.enable = true;
    systemd.services.fprintd = {
    wantedBy = [ "multi-user.target" ];
    serviceConfig.Type = "simple";
    };

    # injecting lactd into amd gpu
    systemd.packages = with pkgs; [ lact ];
    systemd.services.lactd.wantedBy = ["multi-user.target"];

    # Drivers
    services.xserver = {
        enable = true;
        videoDrivers = ["amdgpu" "modesetting"];
    };

    services.displayManager.sddm.enable = true;
    services.displayManager.sddm.wayland.enable = true;
    services.devmon.enable = true;
    security.polkit.enable = true;
    programs.nix-ld.enable = true;
    environment.sessionVariables.NIXOS_OZONE_WL = "1";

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

    nix.settings = {
        substituters = ["https://hyprland.cachix.org"];
        trusted-public-keys = ["hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="];
    };

    # printers
    services.avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
    };


    # print
    services.printing.enable = true;
    services.printing.drivers = [ pkgs.canon-cups-ufr2 pkgs.gutenprint ];



}
