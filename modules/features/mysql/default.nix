{ ... }: {
  flake.nixosModules.mysql = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.sqlcmd ];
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
