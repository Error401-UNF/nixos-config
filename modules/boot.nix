{pkgs, unstable, ...}:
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
    networking.networkmanager.package = unstable.networkmanager;
    networking.firewall.enable = true;


    boot.extraModprobeConfig = ''
    # Disable power management for the MediaTek chip to prevent 'zombie' state
    options mt7921e disable_aspm=1
    '';

    # Optional: Ensure the kernel doesn't try to use generic power saving on the PCI bus for this card
    boot.kernelParams = [ "pcie_aspm=off" ];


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
