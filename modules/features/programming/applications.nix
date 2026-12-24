{ ... }: {
  flake.nixosModules.applications = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      mdterm
      vscode
      jujutsu
      bruno
      cloc
      lazysql
      lazygit
      clang-tools
      devenv
      gnumake
      cmake
      lldb
    ];
  };
}
