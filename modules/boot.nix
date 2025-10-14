{...}:
{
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

    # Garbage Collector
    nix.gc = {
        automatic = true;
        randomizedDelaySec = "14m";
        options = "--delete-older-than 1d";
    };

    # Enable networking
    networking.networkmanager.enable = true;

    networking.hostName = "nixos";

    # AutoLogin
    services.displayManager.autoLogin = {
        enable = true;
        user = "aaronb";
    };

    # Allow unfree packages
    nixpkgs.config = {
        allowUnfree = true;
    };

    # Hybernation
    swapDevices = [
      {
        device = "/var/lib/swapfile";
        size = 32 * 1024; # 32GB in MB
      }
    ];

    boot.kernelParams = ["resume_offset=115032064" "mem_sleep_default=deep"];

    boot.resumeDevice = "/dev/disk/by-uuid/d25a756e-3cb8-4da3-b14a-9a94e2e1a6cb";
}
