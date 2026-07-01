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
    networking.networkmanager.package = unstable.networkmanager;
    networking.firewall.enable = true;
    networking.firewall.allowedTCPPorts = [ 22 ];

    # Openssh
    services.openssh = {
        enable = true;
    };


    # Kernel stuff
    boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;

    # swap
    #boot.kernelParams = [  "pcie_aspm=off" "resume_offset=14444544" "iommu=pt"];

#    swapDevices = [ {
#        device = "/var/lib/swapfile";
#        size = 64 * 1024; # 64gb of swap
#    }];
#    boot.resumeDevice = "/dev/disk/by-uuid/d25a756e-3cb8-4da3-b14a-9a94e2e1a6cb";

    networking.hostName = "Nixos-Server";
    # Allow unfree packages
    nixpkgs.config = {
        allowUnfree = true;
    };
}
