
{pkgs, inputs, ...}:
{
   environment.systemPackages = with pkgs; [
      inputs.caelestia-shell.packages.${pkgs.system}.default
      inputs.caelestia-cli.packages.${pkgs.system}.with-shell
      lm_sensors
   ];
}
