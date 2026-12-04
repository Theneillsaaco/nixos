{ pkgs, ... }:
let 
  # performance -> quantum 128 (~2.7 ms at 48 kHz); any other profile -> 0
  # (remove the forced setting and PipeWire reverts to its normal value, 1024 = ~21 ms).
  script = pkgs.writeShellApplication {
    name = "pipewire-latency-by-profile";
    runtimeInputs = [ pkgs.pipewire pkgs.glib pkgs.power-profiles-daemon ];
    text = ''
      apply() {
        if [ "$(powerprofilesctl get)" = performance ]; then q=128; else q=0; fi
        pw-metadata -n settings 0 clock.force-quantum "$q" >/dev/null
      }

      apply
      gdbus monitor --system --dest net.hadess.PowerProfiles | while read -r line; do
        case "$line" in
          *ActiveProfile*) apply ;;
        esac
      done
    '';
  };
in {
  systemd.user.services.pipewire-latency-by-profile = {
    Unit = {
      Description = "PipeWire: Low latency only with the Performance power profile";
      After = [ "pipewire.service" ];
      Wants = [ "pipewire.service" ];
    };

    Service = {
      ExecStart = "${script}/bin/pipewire-latency-by-profile";
      ExecStopPost = "${pkgs.pipewire}/bin/pw-metadata -n settings 0 clock.force-quantum 0";
      Restart = "on-failure";
      RestartSec = 5;
    };
    
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
