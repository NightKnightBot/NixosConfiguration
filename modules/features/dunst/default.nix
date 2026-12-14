{ inputs, moduleWithSystem, ... }:
{
  flake.nixosModules.dunst = moduleWithSystem (
    { pkgs, self', ... }: {
      services.dunst = {
        enable = true;
        enableX11 = true;
        package = self'.packages.dunst;
      };
    }
  );
  perSystem = { pkgs, lib, ... }: {
    packages.dunst = inputs.wrappers.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.dunst;
      flags = {
        "-conf" = ./dunstrc;
      };
    };
  };
}
