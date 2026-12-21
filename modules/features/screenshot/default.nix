{ moduleWithSystem, ... }:
{
  flake.nixosModules.screenshot = moduleWithSystem (
    { self', pkgs, ... }: {
      environment.systemPackages = [
        self'.packages.screenshot_x11
        self'.packages.screenshot_wayland
        pkgs.coreutils
        pkgs.maim
        pkgs.grim
        pkgs.slurp
        pkgs.xclip
      ];
    }
  );

  perSystem = { pkgs, ... }: {
    packages.screenshot_x11 = pkgs.writeShellApplication {
      name = "screenshot_x11";
      text = builtins.readFile ./screenshot_x11.sh;
    };

    packages.screenshot_wayland = pkgs.writeShellApplication {
      name = "screenshot_wayland";
      text = builtins.readFile ./screenshot_wayland.sh;
    };
  };
}
