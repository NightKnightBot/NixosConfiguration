{ moduleWithSystem, ... }:
{
  flake.nixosModules.thunar = moduleWithSystem (
    { pkgs, self', ... }:
    let
      terminal = "${self'.packages.alacritty}/bin/alacritty --working-directory=%f";
    in
    {
      programs.thunar = {
        enable = true;
        plugins = with pkgs; [
          thunar-volman
          thunar-archive-plugin
          thunar-media-tags-plugin
        ];
      };

      programs.xfconf.enable = true;

      environment.etc."xdg/Thunar/uca.xml".text = ''
        <?xml version="1.0" encoding="UTF-8"?>
        <actions>
          <action>
            <icon>utilities-terminal</icon>
            <name>Open Terminal Here</name>
            <unique-id>open-terminal-here</unique-id>
            <command>${terminal}</command>
            <description>Open a terminal in this folder</description>
            <patterns>*</patterns>
            <startup-notify/>
            <directories/>
          </action>
        </actions>
      '';

      services = {
        gvfs.enable = true;
        tumbler.enable = true;
      };
    }
  );
}
