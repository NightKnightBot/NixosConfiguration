{ ... }:
{
  flake.nixosModules.nix-ld = { pkgs, ... }: {
    programs.nix-ld = {
      enable = true;
      libraries = with pkgs; [
        wayland
        libxkbcommon
        chafa
        libgpg-error
        libGL
        libX11
        e2fsprogs
        gmp
      ];
    };
  };
}
