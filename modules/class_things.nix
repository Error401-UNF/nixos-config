{pkgs,
...}:
{

    services.postgresql = {
        enable = true;
        package = pkgs.postgresql_15;
    };

    nixpkgs.config.allowUnsupportedSystem = true;

    environment.systemPackages = with pkgs; [
        zulu

        # compiler
        rustc
        rust-analyzer
        cargo
        sqlite
        musl



        # databases
        postgresql_15
        pgadmin4
    ];
}
