
{pkgs, inputs, ...}:
{
   environment.systemPackages = with pkgs; [
      inputs.caelestia-cli.packages.${pkgs.system}.with-shell
      inputs.caelestia-shell.packages.${pkgs.system}.default
      lm_sensors
   ];
}
