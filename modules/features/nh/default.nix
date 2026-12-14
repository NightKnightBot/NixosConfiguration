{ ... }: {
  flake.nixosModules.nh = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      nix-output-monitor
      nvd
    ];

    programs.nh = {
      enable = true;
      flake = "/home/anand/nixosConfig/";
    };
  };
}
