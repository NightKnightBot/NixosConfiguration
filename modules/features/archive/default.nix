{ ... }: {
  flake.nixosModules.archive = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      unzip
      unrar
      zip
      kdePackages.ark
    ];
  };
}
