
{  pkgs, inputs, ...}: {
    home.stateVersion = "24.11";
    home.username = "aaronb";
    home.homeDirectory = builtins.getEnv "HOME";


    # cursor
    #home.file.".icons/default".source = "${pkgs.vanilla-dmz}/share/icons/Vanilla-DMZ";


    programs.bash = {
      enable = true;
      bashrcExtra = ''
        . ~/oldbashrc/.bashrc
      '';
    };
    home.packages = [ pkgs.atool pkgs.httpie ];
}
