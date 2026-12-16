{ moduleWithSystem, ... }:
{
  flake.nixosModules.screenshotx11 = moduleWithSystem (
    { self', pkgs, ... }: {
      environment.systemPackages = [
        self'.packages.screenshot
        pkgs.coreutils
        pkgs.maim
        pkgs.xclip
        pkgs.rofi
      ];
    }
  );

  perSystem = { pkgs, ... }: {
    packages.screenshot = pkgs.writeShellApplication {
      name = "screenshot";
      text = builtins.readFile ./screenshot.sh;
    };
  };
}
