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
    boot.supportedFilesystems = [ "ntfs" ];

    # Garbage Collector
    nix.gc = {
        automatic = true;
        randomizedDelaySec = "14m";
        options = "--delete-older-than 1d";
    };

    # Enable networking
    networking.networkmanager.enable = true; #nn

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
}
