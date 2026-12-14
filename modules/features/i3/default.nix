{ moduleWithSystem, inputs, ... }: {

  flake.nixosModules.i3 = moduleWithSystem (
    { self', ... }: { pkgs, ... }: {
      nixpkgs.config.allowUnfree = true;
      services.xserver.windowManager.i3 = {
        enable = true;
        package = self'.packages.i3;
        extraPackages = with pkgs; [
          dex
          i3status
          i3lock
          libinput-gestures
          xwallpaper
          ueberzugpp
          upower-notify
        ];
      };
    }
  );
  perSystem =
    { pkgs, ... }:
    {
      packages.i3 = inputs.wrappers.lib.wrapPackage {
        inherit pkgs;
        package = pkgs.i3;
        flags = {
          "-c" = pkgs.writeText "config" (
            builtins.replaceStrings
              [ "./wallpaper.png" "./lockscreen.png" ]
              [ "${./win7wallpaper.png}" "${./lockscreen.png}" ]
              (builtins.readFile ./config)
          );
        };
      };
    };
}
