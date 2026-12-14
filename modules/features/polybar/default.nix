{ inputs, moduleWithSystem, ... }:
{
  flake.nixosModules.polybar = moduleWithSystem (
    { self', ... }:
    {
      environment.systemPackages = [ self'.packages.polybar ];
    }
  );
  perSystem =
    { pkgs, ... }:
    let
      playerctlScript = pkgs.writeShellScriptBin "polybar-playerctl" (
        builtins.readFile ./polybar/playerctl.sh
      );
    in
    {
      packages.polybar = inputs.wrappers.lib.wrapPackage {
        inherit pkgs;
        package = pkgs.polybar;
        runtimePkgs = [
          playerctlScript
          pkgs.playerctl
        ];

        flags = {
          "-c" = ./polybar/config.ini;
        };
      };
    };
}
