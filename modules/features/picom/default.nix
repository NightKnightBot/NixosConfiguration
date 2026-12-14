{ ... }:
{
  flake.nixosModules.picom = { ... }: {
    services.picom = {
      enable = true;
      backend = "glx";
      vSync = true;
    };
  };
}
