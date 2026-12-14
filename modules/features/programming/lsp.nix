{ ... }: {
  flake.nixosModules.lsp = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      jdt-language-server
      nil
      lua-language-server
      tinymist
      gopls
      harper
      vtsls
      emmet-ls
    ];
  };
}
