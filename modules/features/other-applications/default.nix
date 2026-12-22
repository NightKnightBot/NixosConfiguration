{ ... }: {
  flake.nixosModules.other-applications = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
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
