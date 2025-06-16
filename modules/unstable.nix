{pkgs-unstable, ... }:
{
    environment.systemPackages = with pkgs-unstable; [
     #all of gstreamer for wine
        gst_all_1.gst-plugins-base
        gst_all_1.gst-plugins-good
        gst_all_1.gst-libav
        gst_all_1.gst-plugins-bad
    ];
}
