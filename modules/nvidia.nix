{ config, pkgs, lib, ... }:

{
  # 1. Force the system to load the proprietary NVIDIA kernel modules
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.nvidia = {
    open = false;
    modesetting.enable = true;
    nvidiaSettings = true; # control pannel
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    powerManagement.enable = true;
  };

   boot.kernelParams = [
     "nvidia-drm.modeset=1"
     "nvidia-drm.fbdev=1"
   ];
  environment.variables = {
    # GBM_BACKEND = "nvidia-drm";
    "__GLX_VENDOR_LIBRARY_NAME" = "nvidia";
    LIBVA_DRIVER_NAME = "nvidia";
    NIXOS_OZONE_WL = "1";
  };
}
