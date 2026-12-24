{ ... }: {
  flake.nixosModules.anand-miniConfiguration = { pkgs, ... }: {
    environment = {
      localBinInPath = true;
      systemPackages = with pkgs; [
        xrandr
        arandr
        xss-lock
        brightnessctl
        vim
        pavucontrol
        networkmanagerapplet
        pass
        dmenu-wayland
        libnotify
        wlr-randr
        trash-cli
        sshfs
        man-pages
        man-pages-posix
        upower-notify
      ];
    };

    environment.sessionVariables = {
      EDITOR = "nvim";
      TERMINAL = "alacritty";
      CC = "clang";
      GOPATH = "$HOME/.local/share/go";
      PATH = [ "$HOME/.local/share/go/bin" ];
    };

    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    nixpkgs.config.allowUnfree = true;
    system.stateVersion = "25.11"; # DO NOT CHANGE THIS

    services = {
      printing.enable = true;
      upower.enable = true;
    };

    imports = [
      ../../system/_hardware-configuration.nix
    ];

    documentation.dev.enable = true;
    services.gnome.gnome-keyring.enable = true;

    services.logind.settings.Login = {
      HandlePowerKey = "ignore";
      LidSwitchIgnoreInhibited = "no";
    };

    i18n.inputMethod = {
      enable = true;
      type = "ibus";
    };

    time.timeZone = "Asia/Kolkata";
  };
}
