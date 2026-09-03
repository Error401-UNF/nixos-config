{pkgs, unstable, nix-cachyos-kernel, inputs, ...}:
{
    # set up greeter
    imports = [
        inputs.noctalia-greeter.nixosModules.default
    ];
    programs.noctalia-greeter = {
        enable = true;
        # Optional: extra flags after `--` on noctalia-greeter-session
        greeter-args = "";
        settings = {
            cursor = {
                theme = "cafe32";
                size = 32;
                path = "${../icons}";
            };
            session = {
                default = "hyprland";
            };
            appearance = {
                scheme = "Synced";
            };
            appearance.wallpaper = {
                path = "/var/lib/noctalia-greeter/wallpaper.png";
                fill_mode = "fill";
            };
            auth = {
                allow_empty_password = true;
            };
        };
    };

    services.greetd.enable = true;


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

    networking.hostName = "RandomLaptop";
    # Allow unfree packages
    nixpkgs.config = {
        allowUnfree = true;
    };
}
