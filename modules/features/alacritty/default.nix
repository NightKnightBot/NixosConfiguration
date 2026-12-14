{ moduleWithSystem, inputs, ... }: {

  flake.nixosModules.alacritty = moduleWithSystem (
    { self', ... }:
    { pkgs, ... }: {
      environment.systemPackages = [ self'.packages.alacritty ];
      xdg.terminal-exec = {
        enable = true;
        settings = {
          default = [ "alacritty.desktop" ];
        };
      };

      fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
    }
  );
  perSystem = { pkgs, lib, ... }: {
    packages.alacritty = inputs.wrappers.wrappers.alacritty.wrap {
      inherit pkgs;
      settings = {
        general.import = [ "${./theme.toml}" ];

        font = {
          size = 9.0;
          normal.family = "JetBrainsMono Nerd Font Mono";
          bold.family = "JetBrainsMono Nerd Font Mono";
          italic.family = "JetBrainsMono Nerd Font Mono";
          bold_italic.family = "JetBrainsMono Nerd Font Mono";
        };

        scrolling = {
          history = 10000;
          multiplier = 3;
        };

        keyboard.bindings = [
          {
            key = "V";
            mods = "Control|Shift";
            action = "Paste";
          }
          {
            key = "C";
            mods = "Control|Shift";
            action = "Copy";
          }
        ];

        env.TERM = "xterm-256color";
      };
    };
  };
}
