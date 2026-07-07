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

  # 2. Kernel Parameters required for seamless Wayland/Hyprland operations
   boot.kernelParams = [
     "nvidia-drm.modeset=1"
     "nvidia-drm.fbdev=1" # Provides a smoother tty fallback experience
   ];

  # 3. Environment variables to force Wayland and apps to cooperate with NVIDIA
  environment.variables = {
    # Tells Hyprland and other hardware-accelerated apps to target the discrete GPU
    # GBM_BACKEND = "nvidia-drm";
    "__GLX_VENDOR_LIBRARY_NAME" = "nvidia";
    LIBVA_DRIVER_NAME = "nvidia";
    # Electron/Chromium Wayland fixes
    NIXOS_OZONE_WL = "1";
  };
}
