{ inputs, moduleWithSystem, ... }: {
  flake.nixosModules.rofi = moduleWithSystem (
    { self', pkgs, ... }: {
      environment.systemPackages = [
        self'.packages.rofi
        pkgs.rofimoji
      ];
    }
  );
  perSystem = { pkgs, ... }: {
    packages.rofi = inputs.wrappers.wrappers.rofi.wrap {
      inherit pkgs;
      "config.rasi".content = ''
        configuration {
          kb-accept-entry: "Return,KP_Enter,Control+m";
          kb-remove-to-eol: "";
          kb-row-down: "Down,Control+j";
          kb-row-up: "Up,Control+k";
        }
        @theme "${./catpuccin.rasi}"
      '';
    };
  };
}
