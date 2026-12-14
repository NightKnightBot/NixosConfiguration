{ inputs, moduleWithSystem, ... }:
{
  flake.nixosModules.git = moduleWithSystem (
    { self', ... }: {
      environment.systemPackages = [ self'.packages.git ];
    }
  );

  perSystem = { pkgs, ... }: {
    packages.git = inputs.wrappers.wrappers.git.wrap {
      inherit pkgs;
      settings = {
        user = {
          name = "anand";
          email = "anand.panchdhari@gmail.com";
        };
        init.defaultBranch = "main";
      };
    };
  };
}
