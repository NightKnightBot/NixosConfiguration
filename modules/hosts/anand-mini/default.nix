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
      foot
      git
      gnupg
      gtk
      helium
      i3
      imv
      mango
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
      screenshot
      spelunky
      # sxhkd
      thunar
      waybar
      zathura
      zsh
    ];
  };
}
