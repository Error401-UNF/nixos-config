{ ... }:
let
  aagl = import (builtins.fetchTarball "https://github.com/ezKEa/aagl-gtk-on-nix/archive/release-24.11.tar.gz");
in
{
    imports =[
        aagl.module
    ];

    # anime
    nix.settings = {
        #substituters = [ "https://ezkea.cachix.org" ];
        #trusted-public-keys = [ "ezkea.cachix.org-1:ioBmUbJTZIKsHmWWXPe1FSFbeVe+afhfgqgTSNd34eI=" ];
        experimental-features = [ "nix-command" "flakes" ];
    };
    programs.honkers-railway-launcher = {
        enable = true;
        package = aagl.honkers-railway-launcher;
    };
    programs.sleepy-launcher = {
        enable = true;
        package = aagl.sleepy-launcher;
    };
    environment.variables = {
        GSK_RENDERER = "opengl";
    };
}
