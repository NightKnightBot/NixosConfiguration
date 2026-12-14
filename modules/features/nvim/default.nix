{ inputs, moduleWithSystem, ... }: {
  flake.nixosModules.nvim = moduleWithSystem (
    { pkgs, self', ... }: {
      environment.systemPackages = [ pkgs.tree-sitter ];
      programs.neovim = {
        enable = true;
        defaultEditor = true;
        viAlias = true;
        vimAlias = true;
        package = self'.packages.nvim;
      };
    }
  );

  perSystem = { pkgs, ... }: {
    packages.nvim = inputs.wrappers.wrappers.neovim.wrap {
      inherit pkgs;
      settings.config_directory = ./nvim;
      runtimePkgs = with pkgs; [
        lua-language-server
        git
      ];
    };
  };
}
