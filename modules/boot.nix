{pkgs, unstable, nix-cachyos-kernel, ...}:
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
    boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;

    boot.initrd.kernelModules = [ "amdgpu" "ntsync" ];
    boot.supportedFilesystems = [ "ntfs" ];

    # Enable networking
    networking.networkmanager.enable = true;
    networking.networkmanager.package = unstable.networkmanager;
    networking.firewall.enable = true;


#     boot.extraModprobeConfig = ''
#     # Disable power management for the MediaTek chip to prevent 'zombie' state
#     options mt7921e disable_aspm=1
#     '';

    # Optional: Ensure the kernel doesn't try to use generic power saving on the PCI bus for this card
#     boot.kernelParams = [ "pcie_aspm=off" "resume_offset=29468672" "iommu=pt"];
#
#     swapDevices = [ {
#         device = "/var/lib/swapfile";
#         size = 32 * 1024; # 32gb of swap
#         randomEncryption.enable = true;
#     }];
#     boot.resumeDevice = "/dev/disk/by-uuid/fb5b4c50-99b1-4dc0-acf3-23e611c5f4e2";

    networking.hostName = "nixos";
    # Allow unfree packages
    nixpkgs.config = {
        allowUnfree = true;
    };
}
