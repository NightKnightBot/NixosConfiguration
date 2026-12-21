{ inputs, moduleWithSystem, ... }: {
  flake.nixosModules.waybar = moduleWithSystem (
    { self', ... }:
    {
      environment.systemPackages = [ self'.packages.waybar ];
    }
  );
  perSystem =
    { pkgs, ... }:
    {
      packages.waybar = inputs.wrappers.wrappers.waybar.wrap {
        inherit pkgs;
        configFile.path = ./config.jsonc;
        "style.css".path = ./style.css;
      };
    };
}
