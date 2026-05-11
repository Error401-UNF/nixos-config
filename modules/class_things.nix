{pkgs, ...}:
{

    nixpkgs.config.allowUnsupportedSystem = true;

    environment.systemPackages = with pkgs; [
        zulu

        # compiler
        rustc
        rust-analyzer
        cargo
        sqlite
        musl
    ];
}
