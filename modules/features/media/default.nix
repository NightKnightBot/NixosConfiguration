{ ... }: {
  flake.nixosModules.media = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      handbrake
      mpv
      imagemagick
      gimp3
      ffmpeg
      obs-studio
      easyeffects
      calibre
    ];
  };
}
