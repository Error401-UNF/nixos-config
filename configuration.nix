# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

# to rebuild use
# sudo nixos-rebuild switch --flake /etc/nixos#nixos-personal
# collect garbage
# sudo nix-collect-garbage -d

{inputs, pkgs, ...}:

{
    imports =
    [
      ./hardware-configuration.nix
      ./modules
    ];

    nix.settings.experimental-features = [ "nix-command" "flakes" ];

    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users.aaronb = {
      isNormalUser = true;
      description = "Aaron Brey";
      extraGroups = [ "networkmanager" "wheel" "vboxusers" "audio" "input"];
    };
    home-manager.useUserPackages = true;
    home-manager.useGlobalPkgs = true;

    environment.systemPackages = with pkgs; [
      inputs.caelestia-shell.packages.${pkgs.system}.default
    ];


    # hyperland
    programs.hyprland = {
      enable = true;
      package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;

      portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
      xwayland.enable = true;
    };




    system.stateVersion = "25.05";
}
