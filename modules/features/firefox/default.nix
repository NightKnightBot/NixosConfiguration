{ ... }:
{
  flake.nixosModules.firefox =
    { pkgs, ... }:
    {
      programs.firefox = {
        enable = true;
        policies = {
          IPProtectionAvailable = true;
        };
      };
    };
}
