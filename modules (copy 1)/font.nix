{pkgs, ... }:
{
    fonts = {
        enableDefaultPackages = true;
        enableGhostscriptFonts = true;
        fontconfig.cache32Bit = true;
        #fontconfig.defaultFonts.monospace = ["sansSerif" "serif"];
        packages = with pkgs; [
            font-awesome
            noto-fonts
            noto-fonts-cjk-sans
            noto-fonts-cjk-serif
            noto-fonts-color-emoji
            corefonts
            cantarell-fonts
        ];
    };
}
