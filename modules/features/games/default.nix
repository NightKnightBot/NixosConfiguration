{ self, ... }:
{
  flake.nixosModules.games = { pkgs, ... }: {
    imports = with self.nixosModules; [
      spelunky
    ];
    environment.systemPackages = with pkgs; [
      prismlauncher
      fallout-ce
    ];
  };
}
