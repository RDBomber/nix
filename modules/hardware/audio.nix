{lib, pkgs, ...}:
{
   services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        wireplumber.enable = true;
        configPackages = [
          (pkgs.writeTextDir "share/pipewire/pipewire.conf.d/10-properties.conf" ''
            context.properties = {
              default.clock.rate = 48000
              default.clock.allowed-rates = [ 44100 48000 88200 96000 192000 ]
              #default.clock.allowed-rates = [ 44100 48000 ]
            }
          '')
        ];
      };
  services.mpd.enable = true;

  security.rtkit.enable = true;

  environment.systemPackages = with pkgs; [
    easyeffects
    pipeweaver
    qpwgraph
  ];

  systemd.user = { # pulled from nytem's nix config, thanks nytem
      services = {
        easyeffects = {
          description = "EasyEffects service";
          after = [ "tray.target" "xdg-desktop-portal-hyprland.service" ];
          partOf = [ "tray.target" ];
          wantedBy = [ "tray.target" ];
          enableDefaultPath = false;
          enable = true;
          serviceConfig = {
            Type = "exec";
            Slice = "session.slice";
            ExecStart = "${lib.getExe pkgs.easyeffects} --service-mode -w";
          };
        };

        pipeweaver = {
          description = "Pipeweaver service";
          after = [ "tray.target" ];
          partOf = [ "tray.target" ];
          wantedBy = [ "tray.target" ];
          enableDefaultPath = false;
          enable = true;
          serviceConfig = {
            Type = "exec";
            Slice = "session.slice";
            ExecStart = "${pkgs.pipeweaver}/bin/pipeweaver-daemon --background";
          };
        };
      };
    };



}
