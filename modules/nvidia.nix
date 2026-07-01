{ config, pkgs, lib, ... }:

{
  # 1. Force the system to load the proprietary NVIDIA kernel modules
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.nvidia = {
    # CRITICAL: Maxwell (GTX 970) does NOT support NVIDIA's open-source module.
    # Setting this to true will completely break your display on this card.
    open = false;

    # Required for Wayland/Hyprland compositors to function
    modesetting.enable = true;

    # Enable the NVIDIA settings control panel (accessible via CLI/GUI)
    nvidiaSettings = true;

    # Use the stable production driver stream that supports the 900-series
    package = config.boot.kernelPackages.nvidiaPackages.stable;

    # Power management choices (can fix suspend/resume issues if they occur)
    powerManagement.enable = false;
    powerManagement.finegrained = false;
  };

  # 2. Kernel Parameters required for seamless Wayland/Hyprland operations
  boot.kernelParams = [
    "nvidia-drm.modeset=1"
    "nvidia-drm.fbdev=1" # Provides a smoother tty fallback experience
  ];

  # 3. Environment variables to force Wayland and apps to cooperate with NVIDIA
  environment.variables = {
    # Tells Hyprland and other hardware-accelerated apps to target the discrete GPU
    GBM_BACKEND = "nvidia-drm";
    "__GLX_VENDOR_LIBRARY_NAME" = "nvidia";
    LIBVA_DRIVER_NAME = "nvidia";

    # Electron/Chromium Wayland fixes
    NIXOS_OZONE_WL = "1";
  };
}
