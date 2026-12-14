{ ... }:
{
  flake.nixosModules.clipboard =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        xclip
        copyq
      ];
    };
}
