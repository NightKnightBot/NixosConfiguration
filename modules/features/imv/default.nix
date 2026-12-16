{ inputs, moduleWithSystem, ... }:
{
  flake.nixosModules.imv = moduleWithSystem (
    { pkgs, self', ... }:
    {
      environment.systemPackages = [ self'.packages.imv ];
    }
  );

  perSystem =
    { pkgs, ... }:
    {
      packages.imv = inputs.wrappers.wrappers.imv.wrap {
        inherit pkgs;
        settings = {
          options.background = "000000";
          aliases.x = "close";
          binds."<Ctrl+r>" = "rotate by 90";
        };
      };
    };
}
