{ ... }:
{
  flake.nixosModules.xserver =
    { pkgs, ... }:
    {

      services.xserver = {
        enable = true;
        dpi = 96;
        xkb = {
          layout = "us";
          options = "caps:escape";
        };

        autoRepeatDelay = 200;
        autoRepeatInterval = 35;
        videoDrivers = [ "modesetting" ];
      };

    };
}
