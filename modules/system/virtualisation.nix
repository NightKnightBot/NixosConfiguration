{ ... }: {
  flake.nixosModules.virtualisation = { pkgs, lib, ... }: {
    virtualisation = {
      libvirtd.enable = false;
      docker = {
        enable = true;
        enableOnBoot = true;
      };
    };

    systemd.services.docker.wantedBy = lib.mkForce [ ];
  };
}
