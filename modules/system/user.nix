{ ... }: {
  flake.nixosModules.user = { pkgs, ... }: {
    nix.settings.trusted-users = [
      "root"
      "anand"
    ];

    users.users.anand = {
      isNormalUser = true;
      initialPassword = "pass";
      extraGroups = [
        "wheel"
        "network"
        "input"
        "uinput"
        "video"
        "adbusers"
        "libvirtd"
        "kvm"
      ];
    };

  };
}
