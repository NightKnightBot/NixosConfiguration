{ ... }: {
  flake.nixosModules.music = { pkgs, self', ... }: {

    environment.systemPackages = with pkgs; [
      rmpc
      spotifast
      spotdl
      picard
    ];

    services.mpd = {
      enable = true;
      user = "anand";
      settings = {
        music_directory = "/home/anand/Music";
        audio_output = [
          {
            type = "pipewire";
            name = "PipeWire Output";
          }
        ];
      };
    };

    systemd.services.mpd.environment.XDG_RUNTIME_DIR = "/run/user/1000";

    systemd.user.services.mpd-mpris = {
      description = "MPRIS bridge for MPD";
      wantedBy = [ "default.target" ];
      serviceConfig = {
        ExecStart = "${pkgs.mpd-mpris}/bin/mpd-mpris";
        Restart = "on-failure";
        RestartSec = 5;
      };
    };

    services.playerctld.enable = true;

    systemd.user.services.spotifyd = {
      description = "Spotify Connect daemon";
      wantedBy = [ "default.target" ];
      serviceConfig = {
        ExecStart = "${pkgs.spotifyd}/bin/spotifyd --no-daemon --backend pulseaudio --device-name nixos-spotifyd --bitrate 320 --zeroconf-port 1234";
        Restart = "on-failure";
        RestartSec = 5;
      };
    };

    networking.firewall.allowedTCPPorts = [ 1234 ];
    networking.firewall.allowedUDPPorts = [ 5353 ]; # discovery

  };
}
