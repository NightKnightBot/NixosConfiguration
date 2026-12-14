{ ... }: {
  flake.nixosModules.other-applications = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      fallout-ce
      qalculate-gtk
      libreoffice
      tree
      nb
      dysk
      qbittorrent
      btop
      wget
      localsend
      kdePackages.kleopatra
    ];
  };
}
