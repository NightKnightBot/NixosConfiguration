{ ... }: {
  flake.nixosModules.mysql = { pkgs, lib, ... }: {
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

    systemd.services.mysql.wantedBy = lib.mkForce [ ];
  };
}
