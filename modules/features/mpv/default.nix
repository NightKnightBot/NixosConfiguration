{ inputs, moduleWithSystem, ... }:
{
  flake.nixosModules.yazi = moduleWithSystem (
    { self', ... }: {
      environment.systemPackages = [ self'.packages.yazi ];
      services.udisks2.enable = true;
    }
  );

  perSystem = { pkgs, ... }: {
    packages.yazi = inputs.wrappers.wrappers.yazi.wrap {
      inherit pkgs;

      plugins = {
        inherit (pkgs.yaziPlugins)
          mount
          git
          smart-enter
          smart-filter
          toggle-pane
          chmod
          full-border
          ;
      };

      initLua = ''
        require("git"):setup { order = 1500 }
        require("full-border"):setup()
      '';

      settings.keymap.mgr.prepend_keymap = [
        {
          on = "M";
          run = "plugin mount";
          desc = "Mount manager";
        }
        {
          on = "l";
          run = "plugin smart-enter";
          desc = "Enter or open";
        }
        {
          on = "F";
          run = "plugin smart-filter";
          desc = "Smart filter";
        }
        {
          on = "T";
          run = "plugin toggle-pane max-preview";
          desc = "Maximize preview";
        }
        {
          on = [
            "c"
            "m"
          ];
          run = "plugin chmod";
          desc = "Chmod selected files";
        }
      ];

      settings.yazi.plugin.prepend_fetchers = [
        {
          url = "*";
          run = "git";
          group = "git";
        }
        {
          url = "*/";
          run = "git";
          group = "git";
        }
      ];

      runtimePkgs = with pkgs; [
        git
        util-linux # provides lsblk, for mount
      ];
    };
  };
}
