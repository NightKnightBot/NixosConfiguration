{ ... }: {
  flake.nixosModules.gtk =
    { pkgs, lib, ... }:
    let
      catppuccinPython = pkgs.fetchFromGitHub {
        owner = "catppuccin";
        repo = "python";
        rev = "v1.3.2";
        hash = "sha256-spPZdQ+x3isyeBXZ/J2QE6zNhyHRfyRQGiHreuXzzik=";
      };

      themeName = "Catppuccin-Mocha-Standard-Mauve-Dark";

      theme = pkgs.stdenvNoCC.mkDerivation {
        pname = "catppuccin-gtk-brycewalker";
        version = "2024-02-24";

        src = pkgs.fetchFromGitHub {
          owner = "brycewalkerdev";
          repo = "catppuccin-gtk";
          rev = "26b0d12b1b3f0d3266581f08e428d335eba8b2b2";
          fetchSubmodules = true;
          hash = "sha256-U3T4WtgT0O8FD4vyzpmjk9oohcG0ttolRWJBwkiEEfU=";
        };

        # python313: the script's argparse usage breaks on 3.14
        nativeBuildInputs = with pkgs; [
          python313
          sassc
          which
        ];

        dontBuild = true;
        installPhase = ''
          patchShebangs colloid
          export HOME=$TMPDIR PYTHONPATH=${catppuccinPython}
          python3 install.py mocha --accent mauve --dest $out/share/themes
          test -f $out/share/themes/${themeName}/gtk-3.0/gtk.css
        '';
      };

      gtk4Dir = "${theme}/share/themes/${themeName}/gtk-4.0";

      settingsIni = ''
        [Settings]
        gtk-theme-name=${themeName}
        gtk-icon-theme-name=Papirus-Dark
        gtk-font-name=Noto Sans 11
        gtk-application-prefer-dark-theme=1
      '';
    in
    {
      environment.systemPackages = [
        theme
        pkgs.papirus-icon-theme
      ];
      fonts.packages = [ pkgs.noto-fonts ];

      programs.dconf = {
        enable = true;
        profiles.user.databases = [
          {
            settings."org/gnome/desktop/interface" = {
              gtk-theme = themeName;
              icon-theme = "Papirus-Dark";
              font-name = "Noto Sans 11";
              color-scheme = "prefer-dark";
            };
          }
        ];
      };

      environment.etc = {
        "xdg/gtk-3.0/settings.ini".text = settingsIni;
        "xdg/gtk-4.0/settings.ini".text = settingsIni;
      };

      # libadwaita apps only pick up CSS from the user's config
      systemd.user.tmpfiles.rules = [
        "L+ %h/.config/gtk-4.0/assets - - - - ${gtk4Dir}/assets"
        "L+ %h/.config/gtk-4.0/gtk.css - - - - ${gtk4Dir}/gtk.css"
        "L+ %h/.config/gtk-4.0/gtk-dark.css - - - - ${gtk4Dir}/gtk-dark.css"
      ];
    };
}
