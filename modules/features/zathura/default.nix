{ inputs, moduleWithSystem, ... }: {
  flake.nixosModules.zathura = moduleWithSystem (
    { self', ... }:
    {
      environment.systemPackages = [ self'.packages.zathura ];
    }
  );

  perSystem = { pkgs, ... }: {
    packages.zathura = inputs.wrappers.wrappers.zathura.wrap {
      inherit pkgs;
      settings = {
        "selection-clipboard" = "clipboard";
      };
    };
  };
}
