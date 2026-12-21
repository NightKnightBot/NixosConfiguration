{ ... }: {
  flake.nixosModules.virtualisation = { pkgs, ... }: {
    virtualisation = {
      libvirtd.enable = false;
      docker = {
        enable = true;
        enableOnBoot = true;
      };
    };
  };
}
