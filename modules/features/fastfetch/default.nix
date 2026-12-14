{ inputs, moduleWithSystem, ... }: {
  flake.nixosModules.fastfetch = moduleWithSystem (
    { pkgs, self', ... }:
    {
      environment.systemPackages = [ self'.packages.fastfetch ];
    }
  );
  perSystem =
    { pkgs, ... }:
    {
      packages.fastfetch = inputs.wrappers.lib.wrapPackage {
        inherit pkgs;
        package = pkgs.fastfetch;
        flags = {
          "-c" = pkgs.writeText "config.jsonc" (
            builtins.replaceStrings [ "./trueimage.jpg" ] [ "${./trueimage.jpg}" ] (
              builtins.readFile ./config.jsonc
            )
          );
        };
      };
    };
}
