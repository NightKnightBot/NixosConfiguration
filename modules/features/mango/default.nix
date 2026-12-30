{ inputs, moduleWithSystem, ... }:
{
  flake.nixosModules.mango = moduleWithSystem (
    { self', pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        wmenu
        swaybg
        wl-clipboard
        wlr-randr
      ];

      xdg.portal = {
        enable = true;
        wlr = {
          enable = true;
          settings.screencast = {
            chooser_type = "simple";
            chooser_cmd = "${pkgs.slurp}/bin/slurp -f 'Monitor: %o' -or";
          };
        };
        extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
        config.mango = {
          default = [ "gtk" ];
          "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
          "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
        };
      };

      programs.mango = {
        enable = true;
        package = self'.packages.mango;
      };
    }
  );
  perSystem = { pkgs, lib, ... }: {
    packages.mango = inputs.wrappers.wrappers.mangowc.wrap {
      inherit pkgs;
      autostart_sh = ''
        dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=mango
        nm-applet &
        copyq &
        swaybg -m fill -i ${./wallpaper.png} &
        dunst &
        upower-notify &
        waybar &
        foot --server &
      '';
      sourcedFiles = [ ./config.conf ];
    };
  };
}
