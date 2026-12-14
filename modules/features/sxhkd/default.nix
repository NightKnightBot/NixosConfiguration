{ inputs, moduleWithSystem, ... }:
{
  flake.nixosModules.sxhkd = moduleWithSystem (
    { pkgs, self', ... }: {
      environment.systemPackages = [ self'.packages.sxhkd ];
    }
  );

  perSystem = { pkgs, ... }: {
    packages.sxhkd = inputs.wrappers.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.sxhkd;
      flags = {
        "-c" = ./config;
      };
    };
  };
}
