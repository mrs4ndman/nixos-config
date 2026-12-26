{ ... }:
{
  programs.waybar = {
    enable = true;

    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 30;
        spacing = 8;

        modules-left = [
          "sway/workspaces"
          "sway/window"
        ];

        modules-center = [
          "custom/player"
          # "custom/asus-profile"
          "clock"
        ];

        modules-right = [
          "backlight"
          "pulseaudio"
          "battery"
          "memory"
          "bluetooth"
          "network#wifi"
          "network#ethernet"
          "tray"
        ];

        "sway/workspaces" = {
          disable-scroll = true;
          all-outputs = true;
        };

        "sway/window" = {
          max-length = 50;
        };

        "custom/player" = {
          exec = "playerctl metadata --format='Now playing: {{title}} - {{artist}}' 2>/dev/null || printf 'Nothing playing'";
          interval = 2;
          format = "{}";
          max-length = 70;
          tooltip = false;
        };

        # "custom/asus-profile" = {
        #   backlight = {
        #     device = "amdgpu_b12";
        #     format = "B {percent}%";
        #     tooltip = false;
        #   };
        # };

        pulseaudio = {
          format = "V {volume}%";
          format-muted = "MUT muted";
          scroll-step = 1;
          tooltip = false;
        };

        battery = {
          bat = "BAT0";
          format = "BAT {capacity}%";
          format-charging = "BOLT {capacity}%";
          format-plugged = "BOLT {capacity}%";
          format-full = ":) MAX";
          format-alt = "{time} {power}";
          states = {
            warning = 50;
            critical = 20;
          };
          tooltip = true;
        };

        bluetooth = {
          format = "BT {status}";
          format-connected = "BT {device_alias}";
          on-click = "kitty bluetui";
        };

        memory = {
          interval = 5;
          format = "RAM {used:0.1f}G";
          format-degraded = "RAM {avail:0.1f}G";
          states = {
            warning = 80;
            critical = 95;
          };
          tooltip = true;
        };

        "network#wifi" = {
          interface = "wlo1";
          format-wifi = "W:{signalStrength}% {bitrate} - {ipaddr}";
          format-disconnected = "W (·)";
          tooltip = true;
        };

        "network#ethernet" = {
          interface = "enp3s0";
          format-ethernet = "LINK -> {ipaddr}";
          format-disconnected = "E (·)";
          tooltip = true;
        };

        clock = {
          interval = 1;
          format = "{:%H:%M:%S %a %d-%m}";
          tooltip = false;
        };
      };
    };
  };
  services.network-manager-applet.enable = true;
}
