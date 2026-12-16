{ self, ... }: {
  flake.nixosModules.programming =
    { ... }:
    {
      imports = with self.nixosModules; [
        lsp
        applications
        compilers
      ];
    };
}
