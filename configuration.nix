# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

# to rebuild use
# sudo nixos-rebuild switch --flake /home/aaronb/nixos-config#laptop
# collect garbage
# sudo nix-collect-garbage -d

{inputs, pkgs, lib, ...}:

{
    imports =
    [
      ./hardware-configuration.nix
      ./modules
    ];


    # global nix settings
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    nix.nixPath = [
    ''
      "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
      "nixos-config=/home/aaronb/nixos-config/configuration.nix"
      "/nix/var/nix/profiles/per-user/root/channels"
  '' ];

    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users.aaronb = {
      isNormalUser = true;
      description = "Aaron Brey";
      extraGroups = [ "networkmanager" "wheel" "audio" "input" "uinput" "dialout"];
    };


    environment.pathsToLink = [
      "/share/hypr"
    ];
    environment.systemPackages = [
      inputs.mass-combat-app.packages.${pkgs.system}.default
      (import inputs.creamlinux-installer { inherit pkgs; })
    ];
    services.udev.extraRules = ''
      # Flipper Zero Serial / RPC
      SUBSYSTEMS=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="5740", TAG+="uaccess", ENV{ID_MM_DEVICE_IGNORE}="1"
      # Flipper Zero DFU Mode
      SUBSYSTEMS=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", TAG+="uaccess"
    '';
    # hyperland
    programs.hyprland = {
      enable = true;
      package = lib.mkForce inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
      portalPackage = lib.mkForce inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
      xwayland.enable = true;
    };
    nixpkgs.config.allowUnfree = true;



    system.stateVersion = "26.05";
}
