{ ... }:
let
  aagl = import (builtins.fetchTarball {
  url = "https://github.com/ezKEa/aagl-gtk-on-nix/archive/release-24.11.tar.gz";
  sha256 = "0rh7w6dlmi2hqc1vwkfc89wqkrm0bl5491qb5s4wr3fr44kadfgs";
});
in
{
    imports =[
        aagl.module
    ];

    # anime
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
