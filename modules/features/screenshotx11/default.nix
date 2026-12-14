{ moduleWithSystem, ... }:
{
  flake.nixosModules.screenshotx11 = moduleWithSystem (
    { self', ... }: {
      environment.systemPackages = [ self'.packages.screenshot ];
    }
  );

  perSystem = { pkgs, ... }: {
    packages.screenshot = pkgs.writeShellApplication {
      name = "screenshot";
      runtimeInputs = with pkgs; [
        coreutils
        maim
        xclip
        rofi
        libnotify
      ];
      text = builtins.readFile ./screenshot.sh;
    };
  };
}
