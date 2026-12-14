{ ... }: {
  flake.nixosModules.ly = { pkgs, ... }: {
    services.displayManager.ly = {
      enable = true;
      settings = {
        clock = "%c";
        bigclock = true;
      };
    };
  };
}
