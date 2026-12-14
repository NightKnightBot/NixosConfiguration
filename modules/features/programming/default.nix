{ self, ... }: {
  flake.nixosModules.programming =
    { ... }:
    let
      modules = with self.nixosModules; [
        lsp
        applications
        compilers
      ];
    in
    {
      imports = modules;
    };
}
