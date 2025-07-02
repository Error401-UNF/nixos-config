{pkgs-unstable, ... }:
{
    environment.systemPackages = with pkgs-unstable; [
        #all of gstreamer for wine
        #gst_all_1.gst-plugins-bad
    ];
}
