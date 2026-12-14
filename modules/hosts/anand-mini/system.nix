{ self, ... }: {
  flake.nixosModules.system =
    { ... }:
    let
      modules = with self.nixosModules; [
        user
        networking
        bootloader
        graphics
        fonts
        xserver
        audio
        # virtualisation
        ly
        libinput
      ];
    in
    {
      imports = modules;
    };
}
