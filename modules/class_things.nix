{pkgs,
...}:
{

    services.postgresql = {
        enable = false;
        initialScript = pkgs.writeText "init-sql-script" ''
        CREATE ROLE postgres WITH SUPERUSER LOGIN PASSWORD 'mypassword';
        -- The superuser 'postgres' will be created if it doesn't exist
        '';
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
        #postgresql
        #pgadmin4
    ];
}
