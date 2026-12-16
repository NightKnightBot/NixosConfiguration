{ ... }:
{
  flake.nixosModules.spelunky =
    { pkgs, ... }:

    let
      pname = "spelunky-classic-hd";
      version = "1.2.2";

      src = pkgs.fetchurl {
        url = "https://github.com/yancharkin/SpelunkyClassicHD/releases/download/${version}/spelunky_classic_hd-linux-x86_64.AppImage";
        hash = "sha256-f1PAPq5hjxQDr4MspaTbBBRlsfI5ImhhAyNQA07Z8ss=";
      };

      appimageContents = pkgs.appimageTools.extract { inherit pname version src; };

      spelunky = pkgs.appimageTools.wrapType2 {
        inherit pname version src;

        extraInstallCommands = ''
          install -Dm444 ${appimageContents}/SpelunkyClassicHD.desktop \
            $out/share/applications/${pname}.desktop
          install -Dm444 ${appimageContents}/SpelunkyClassicHD.png \
            $out/share/pixmaps/SpelunkyClassicHD.png

          # The bundled desktop file hardcodes Path=/usr/bin/ and Exec=SpelunkyClassicHD
          sed -i '/^Path=/d' $out/share/applications/${pname}.desktop
          substituteInPlace $out/share/applications/${pname}.desktop \
            --replace-fail 'Exec=SpelunkyClassicHD' 'Exec=${pname}'
        '';

        meta = {
          description = "Modified version of Derek Yu's Spelunky Classic";
          homepage = "https://github.com/yancharkin/SpelunkyClassicHD";
          mainProgram = pname;
          platforms = [ "x86_64-linux" ];
        };
      };
    in
    {
      environment.systemPackages = [ spelunky ];
    };
}
