{ ... }: {
  flake.nixosModules.compilers = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      jdk25
      python3
      uv
      rustup
      clang
      go
      protobuf
      typst
      nodejs
      vite
    ];
  };
}
