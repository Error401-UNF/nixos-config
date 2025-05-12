
{  pkgs, inputs, ...}: {
    imports = [
      inputs.home-manager.nixosModuels.default
    ];
    home.stateVersion = "24.11";
    home.username = "aaronb";
    home.homeDirectory = builtins.getEnv "HOME";

    # let homemanager manage itself
    programs.home-manager.enable = true;


    # cursor
    home.file.".icons/default".source = "${pkgs.vanilla-dmz}/share/icons/Vanilla-DMZ";


    programs.bash = {
    enable = true;
    bashrcExtra = ''
      . ~/oldbashrc/.bashrc
    '';
  };
}
