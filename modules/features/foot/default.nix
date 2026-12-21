{ inputs, moduleWithSystem, ... }:
{
  flake.nixosModules.foot = moduleWithSystem (
    { self', ... }:
    {
      environment.systemPackages = [ self'.packages.foot ];
    }
  );
  perSystem = { pkgs, ... }: {
    packages.foot = inputs.wrappers.wrappers.foot.wrap {
      inherit pkgs;
      settings = {
        main.font = "JetBrainsMono NF:size=12";
        colors-dark = {
          alpha = 1.0;
          foreground = "dcdccc";
          background = 111111;
        };
        key-bindings = {
          scrollback-up-line = "Control+Shift+k";
          scrollback-down-line = "Control+Shift+j";
          scrollback-up-half-page = "Control+Shift+u";
          scrollback-down-half-page = "Control+Shift+d";
          unicode-input = "Control+Shift+Alt+u";
        };
      };
    };
  };
}
