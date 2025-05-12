{ ... }:
let
  aagl = import (builtins.fetchTarball {
  url = "https://github.com/ezKEa/aagl-gtk-on-nix/archive/release-24.11.tar.gz";
  sha256 = "02k1w1820n5vnwlxqybvj9yckd3k2yvbjngl8nfg48lc9xq7jzvz";
});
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
