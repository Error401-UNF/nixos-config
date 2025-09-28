{pkgs, ...}:
{

    environment.systemPackages = with pkgs; [
        libllvm
        zulu

        # compilers things
        llvmPackages_latest.libclang
        llvmPackages_latest.llvm
        rustc
        libffi
        libxml2
    ];
}
