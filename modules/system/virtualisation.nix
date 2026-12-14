{ ... }: {
  flake.nixosModules.virtualisation = { pkgs, ... }: {
    virtualisation = {
      libvirtd.enable = true;
      docker = {
        enable = true;
        enableOnBoot = true;
      };
    };
  };
}
