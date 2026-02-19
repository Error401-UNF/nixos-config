{pkgs, ...}:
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
    boot.kernelPackages = pkgs.linuxPackages_latest;

    boot.initrd.kernelModules = [ "amdgpu" ];
    boot.supportedFilesystems = [ "ntfs" ];

    # Enable networking
    networking.networkmanager.enable = true;
    networking.firewall.enable = true;

    networking.hostName = "nixos";

    # AutoLogin
    services.displayManager.autoLogin = {
        enable = true;
        user = "aaronb";
    };
    services.logind.settings.Login = {
        HandleLidSwitchDocked = "ignore";
        HandleLidSwitchExternalPower = "ignore";
        HandleLidSwitch = "ignore";
    };
    # Allow unfree packages
    nixpkgs.config = {
        allowUnfree = true;
    };
}
