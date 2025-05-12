# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{...}:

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
      extraGroups = [ "networkmanager" "wheel" "vboxusers"];
    };

    # Home manager setup
    home-manager.users.aaronb = { pkgs, ... }: {
      home.stateVersion = "24.11";
    };
    home-manager.useUserPackages = true;
    home-manager.useGlobalPkgs = true;


    # hyperland
    programs.hyprland = {
      enable = true;
      xwayland.enable = true;
    };



    system.stateVersion = "24.11";
}
