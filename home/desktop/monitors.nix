{ pkgs, ... }:

let
  monitorSwitch = pkgs.writeShellApplication {
    name = "niri-monitor-switch";

    runtimeInputs = [
      pkgs.niri
      pkgs.jq
    ];

    text = ''
      LAPTOP_OUTPUT="eDP-1"
      last_state=""

      while true; do
        if outputs="$(niri msg --json outputs 2>/dev/null)" &&
           external="$(printf '%s\n' "$outputs" |
             jq -r --arg laptop "$LAPTOP_OUTPUT" '
               (.Ok.Outputs // .Outputs // []) |
               any(.[]; .name != $laptop)
             ' 2>/dev/null)"
        then
          case "$external" in
            true)
              if [ "$last_state" != "external" ]; then
                niri msg output "$LAPTOP_OUTPUT" off
                last_state="external"
              fi
              ;;
            false)
              if [ "$last_state" != "internal" ]; then
                niri msg output "$LAPTOP_OUTPUT" on
                last_state="internal"
              fi
              ;;
          esac
        fi

        sleep 2
      done
    '';
  };
in
{
  systemd.user.services.niri-monitor-switch = {
    description = "Automatically switch laptop display";

    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];

    serviceConfig = {
      ExecStart = "${monitorSwitch}/bin/niri-monitor-switch";
      Restart = "on-failure";
      RestartSec = 2;
    };
  };
}