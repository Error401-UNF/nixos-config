{pkgs, unstable, nix-cachyos-kernel, inputs, ...}:
{
    # set up greeter
    imports = [
        inputs.noctalia-greeter.nixosModules.default
    ];
    services.displayManager.noctalia-greeter = {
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
    boot.extraModprobeConfig = ''
    options bluetooth disable_ertm=1
    '';
    boot.growPartition = true;
    boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;



    boot.kernelModules = [ "cros_ec" "cros_ec_lpcs" ];
    boot.initrd.kernelModules = [ "amdgpu" "ntsync" ];
    boot.kernelParams = [
    "amdgpu.lockup_timeout=10000"
    "processor.max_cstate=5"
    ];
    boot.supportedFilesystems = [ "ntfs" ];

    # Enable networking
    networking.networkmanager.enable = true;
    networking.networkmanager.package = unstable.networkmanager;
    networking.firewall.enable = true;

    networking.networkmanager.dispatcherScripts = [
    {
        source = pkgs.writeText "01-disable-wifi-on-ethernet" ''
        IFACE=$1
        ACTION=$2
        if [[ "$IFACE" == "enp198s0f3u1u1" || "$IFACE" =~ ^en ]]; then
            case "$ACTION" in
            up)
                noctalia msg notification-show "Ethernet connected. Turning off Wi-Fi..."
                ${pkgs.networkmanager}/bin/nmcli radio wifi off
                ;;
            down|filename)
                noctalia msg notification-show "Ethernet disconnected. Turning on Wi-Fi..."
                ${pkgs.networkmanager}/bin/nmcli radio wifi on
                ;;
            esac
        fi
        '';
    }
    ];

    networking.hostName = "RandomLaptop";
    # Allow unfree packages
    nixpkgs.config = {
        allowUnfree = true;
    };
}
