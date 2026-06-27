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
    boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;

    boot.initrd.kernelModules = [ "ntsync" ];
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
    boot.kernelParams = [ "pcie_aspm=off" "resume_offset=14444544" "iommu=pt"];

#    swapDevices = [ {
#        device = "/var/lib/swapfile";
#        size = 64 * 1024; # 64gb of swap
#    }];
#    boot.resumeDevice = "/dev/disk/by-uuid/d25a756e-3cb8-4da3-b14a-9a94e2e1a6cb";

    networking.hostName = "nixos";
    # Allow unfree packages
    nixpkgs.config = {
        allowUnfree = true;
    };
}
