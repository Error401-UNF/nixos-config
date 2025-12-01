{pkgs,
...}:
{

    environment.systemPackages = with pkgs; [
        zulu

        # compiler
        rustc
        rust-analyzer
        cargo
        sqlite
        musl


        # databases
        postgresql
    ];
}
