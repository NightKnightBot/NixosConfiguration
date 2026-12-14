{ ... }: {
  flake.nixosModules.mysql = { pkgs, ... }: {
    services.mysql = {
      enable = true;
      package = pkgs.percona-server;
      ensureUsers = [
        {
          name = "root";
          ensurePermissions = {
            "*.*" = "ALL PRIVILEGES";
          };
        }
      ];
    };
  };
}
