{ self, inputs, ... }: {
  flake.nixosConfigurations.anand-mini = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      anand-miniConfiguration
      system

      alacritty
      archive
      auto-cpufreq
      clipboard
      dunst
      fastfetch
      firefox
      git
      gnupg
      gtk
      helium
      i3
      imv
      media
      music
      mysql
      nh
      nix-ld
      nvim
      other-applications
      picom
      polybar
      programming
      rofi
      screenshotx11
      spelunky
      # sxhkd
      thunar
      zathura
      zsh
    ];
  };
}
