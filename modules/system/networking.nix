{ ... }: {
  flake.nixosModules.networking = { ... }: {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          Experimental = true;
          FastConnectable = true;
        };
        Policy = {
          AutoEnable = true;
        };
      };
    };

    systemd.services.NetworkManager-wait-online.enable = false;
    services = {
      blueman.enable = true;
      openssh.enable = true;
    };

    networking = {
      hostName = "anand-mini";

      networkmanager.enable = true;
      firewall = {
        enable = true;
        allowedTCPPorts = [
          80
          8080
          9090
          443
          22
          53317
        ];
        allowedUDPPorts = [
          53317
          5353
        ];
        allowedUDPPortRanges = [
          {
            from = 4000;
            to = 4007;
          }
          {
            from = 8000;
            to = 8010;
          }
        ];
      };
    };
  };
}
