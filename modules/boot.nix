{pkgs, unstable, nix-cachyos-kernel, ...}:
{
    # Bootloader.
    boot.loader.systemd-boot.enable = false;
    boot.loader.efi = {
        canTouchEfiVariables = true;
    };
    boot.loader.grub =  {
        enable = true;
        device = "/dev/sda";
    };
    boot.growPartition = true;
    boot.initrd.kernelModules = [ "ntsync" ];
    boot.supportedFilesystems = [ "ntfs" ];

    # networking
    networking.networkmanager.enable = true;
    networking.networkmanager.package = pkgs.networkmanager;
    networking.firewall.enable = true;
    networking.firewall.allowedTCPPorts = [ 22 ];

    # Openssh
    services.openssh.enable = true;

    # Kernel stuff
    boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;

    networking.hostName = "Nixos-Server";
    nixpkgs.config.allowUnfree = true;
}
