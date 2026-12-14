{ ... }:
{
  flake.nixosModules.libinput =
    { ... }:
    {
      services.libinput = {
        enable = true;
        touchpad = {
          tapping = true;
          naturalScrolling = true;
          horizontalScrolling = true;
          scrollMethod = "twofinger";
          disableWhileTyping = true;
        };
      };
    };
}
