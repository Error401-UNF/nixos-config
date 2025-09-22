{pkgs, ...}:
{

    environment.systemPackages = with pkgs; [
        libllvm
        zulu
    ];
}
