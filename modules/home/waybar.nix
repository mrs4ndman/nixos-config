{ pkgs, ... }:
let rose-pine-css = pkgs.fetchurl {
  url = "https://raw.githubusercontent.com/rose-pine/waybar/refs/heads/main/rose-pine.css";
  hash = "sha256-bnboOjgXrKqIuSZPGPt6fh9DZrA9FEeExlkq75tsmSo=";
}; in {
  xdg.configFile."waybar/rose-pine.css".source = rose-pine-css;

  programs.waybar = {
    enable = true;

    style =''
      @import "./rose-pine.css";
      * {
        font-family: "JetBrainsMono Nerd Font", "Symbols Nerd Font", "Noto Color Emoji", sans-serif;
        font-size: 14px;
        border: none;
        border-radius: 0;
        min-height: 0;
      }

      window#waybar {
        background-color: @base;
        color: @text;
        border-bottom: 1px solid @highlightLow;
      }

      tooltip {
        background-color: @surface;
        border: 1px solid @overlay;
        border-radius: 6px;
      }

      tooltip label {
        color: @text;
      }

      /* Sway Workspaces */
      #workspaces button {
        padding: 0 8px;
        color: @subtle;
        background-color: transparent;
      }

      #workspaces button:hover {
        background-color: @overlay;
        color: @text;
      }

      #workspaces button.focused {
        color: @rose;
        background-color: @surface;
        border-bottom: 2px solid @rose;
      }

      #workspaces button.urgent {
        color: @base;
        background-color: @love;
      }

      #window {
        color: @subtle;
        padding: 0 8px;
      }

      /* Center & Right Modules */
      #clock,
      #mpris,
      #backlight,
      #pulseaudio,
      #battery,
      #memory,
      #bluetooth,
      #network,
      #tray {
        padding: 0 8px;
        background-color: @surface;
        color: @text;
        margin: 3px 0;
        border-radius: 4px;
      }

      #clock {
        color: @foam;
        font-weight: bold;
      }

      #mpris {
        color: @iris;
      }

      #backlight,
      #pulseaudio {
        color: @gold;
      }

      #pulseaudio.muted {
        color: @muted;
      }

      #battery {
        color: @pine;
      }

      #battery.charging,
      #battery.plugged {
        color: @foam;
      }

      #battery.warning:not(.charging) {
        color: @gold;
      }

      #battery.critical:not(.charging) {
        background-color: @love;
        color: @base;
      }
      #memory {
        color: @love;
      }
      #bluetooth,
      #network {
        color: @rose;
      }

      #network.disconnected {
        color: @muted;
      }
    '';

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
          # "custom/asus-profile"
          "clock"
          "mpris"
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
          expand = true;
        };

        "sway/window" = {
          max-length = 50;
        };

        backlight = {
          device = "amdgpu_b12";
          format = "󰳲 {percent}%";
          tooltip = true;
        };

        battery = {
          bat = "BAT0";
          format = "󱊣 {capacity}%";
          format-charging = "󰂄: {capacity}%";
          format-plugged = "🔌 {capacity}%";
          format-full = "󱟢 MAX";
          format-alt = "󱧥 {time} | {power}W";
          states = {
            warning = 50;
            critical = 20;
          };
          tooltip = true;
        };

        clock = {
          interval = 1;
          format = "󰥔 {:%H:%M:%S %a %d-%m}";
          tooltip = false;
        };

        bluetooth = {
          format = " {status}";
          format-connected = " {device_alias}";
          on-click = "kitty bluetui";
        };

        memory = {
          interval = 5;
          format = "  {used:0.1f}G";
          format-degraded = "  {avail:0.1f}G";
          states = {
            warning = 80;
            critical = 95;
          };
          tooltip = true;
        };

        pulseaudio = {
          format = " {volume}%";
          format-muted = "  muted";
          scroll-step = 1;
          tooltip = true;
        };

        tray = {
          spacing = 10;
          reverse-direction = true;
        };

        mpris = {
          format = "{status_icon} {title} - {artist}";
          format-paused = "{status_icon} {title} - {artist}";
          format-stoppped = "{status_icon} {title} - {artist}";
          status-icons = {
            playing = "";
            paused = "";
            stopped = "";
          };
          ignored-players = [ "firefox" ];
        };

        "network#wifi" = {
          interface = "wlo1";
          format-wifi = "󱚻 {essid} {signalStrength}%";
          format-disconnected = "󰖪 ";
          tooltip = false;
          on-click = "kitty wifitui";
        };

        "network#ethernet" = {
          interface = "enp3s0";
          format-ethernet = "󰈀 {ipaddr}";
          format-disconnected = "󰈀 󰈂 ";
          tooltip = false;
          on-click = "kitty nmtui";
        };

      };
    };
  };

  services.network-manager-applet.enable = true;
}
