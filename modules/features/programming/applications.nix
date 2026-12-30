{ ... }: {
  flake.nixosModules.applications = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      mdterm
      vscode
      jujutsu
      bruno
      cloc
      lazysql
      dbeaver-bin
      lazygit
      clang-tools
      (pkgs.devenv.override {
        nixVersions = pkgs.nixVersions // {
          nixComponents_git = pkgs.nixVersions.nixComponents_2_35;
        };
      })
      gnumake
      cmake
      lldb
    ];
  };
}
