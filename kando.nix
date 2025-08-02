# This file defines a function that takes 'self' and 'super' (from Nixpkgs)
# as arguments and returns a set of packages (an overlay).
{ self, super, inputs, ... }:

let
  # We use the 'lib' attribute from self to access helper functions like cleanSource.
  inherit (self) lib;
in
{
  # Define the kando package using buildGoModule.
  kando = super.buildGoModule {
    pname = "kando";
    version = "2.0.0";

    # Use lib.cleanSource to ensure the build starts from the correct directory,
    # preventing the "go.mod file not found" error.
    src = lib.cleanSource inputs.kando;

    # The hash for the Go dependencies.
    # You will need to run `nixos-rebuild switch` once with this dummy hash
    # to get the correct hash from the error message and replace it here.
    vendorHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

    # The 'go.mod' file is located in the root of the source.
    modRoot = "./";

    # This specifies the Go packages to build.
    subPackages = [ "cmd/kando" ];
  };
}
