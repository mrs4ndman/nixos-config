{ pkgs, ... }:

let
  sway-wallpaper = pkgs.writeShellApplication {
    name = "sway-wallpaper";
    runtimeInputs = with pkgs; [
      coreutils
      findutils
      procps
      swaybg
    ];
    text = ''
      wallpaper_dir="$HOME/Pictures/Backgrounds"

      case "''${1:-random}" in
        random)
          if [[ ! -d "$wallpaper_dir" ]]; then
            echo "Wallpaper directory not found: $wallpaper_dir" >&2
            exit 1
          fi

          wallpaper=$(find "$wallpaper_dir" -type f \
            \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) \
            -print0 | shuf -z -n 1 | tr '\0' '\n')

          if [[ -z "$wallpaper" ]]; then
            echo "No supported wallpapers found in: $wallpaper_dir" >&2
            exit 1
          fi
          ;;
        1) wallpaper="$wallpaper_dir/nix-wallpaper-binary-black.png" ;;
        2) wallpaper="$wallpaper_dir/gatito-wallpaper.png" ;;
        3) wallpaper="$wallpaper_dir/dark-red-space.jpg" ;;
        4) wallpaper="$wallpaper_dir/cool-wallpaper-100.png" ;;
        5) wallpaper="$wallpaper_dir/kirby.png" ;;
        6) wallpaper="$wallpaper_dir/wallhaven-thinkpad.png" ;;
        7) wallpaper="$wallpaper_dir/freebsd-red.jpg" ;;
        *)
          echo "Usage: sway-wallpaper [random|1|2|3|4|5|6|7]" >&2
          exit 2
          ;;
      esac

      if [[ ! -f "$wallpaper" ]]; then
        echo "Wallpaper not found: $wallpaper" >&2
        exit 1
      fi

      pkill -x swaybg 2>/dev/null || true
      swaybg --output '*' --mode fill --image "$wallpaper" >/dev/null 2>&1 &
    '';
  };
in
{
  wayland.windowManager.sway = {
    enable = true;
    package = null;
    systemd.enable = true;
    wrapperFeatures.gtk = true;

    config = {
      output = {
        "eDP-2" = {
          scale = "1.25";
        };
      };

      defaultWorkspace = "workspace number 1";

      fonts = {
        names = [ "JetBrainsMono Nerd Font" ];
        size = 11.0;
      };

      focus = {
        followMouse = "always";
      };

      gaps = {
        outer = 3;
        inner = 3;
      };

      colors = {
        focused = {
          border = "#0037AA";
          background = "#0037AA";
          text = "#ffffff";
          indicator = "#2e9ef4";
          childBorder = "#285577";
        };
        # focusedInactive = {
        #   border = "#0037AA";
        #   background = "#0037AA";
        #   text = "#ffffff";
        #   indicator = "#2e9ef4";
        #   childBorder = "#285577";
        # };
      };

      window = {
        border = 2;
        titlebar = false;
        commands = [
          {
            criteria = {
              app_id = "firefox";
            };
            command = "border none";
          }
          {
            criteria = {
              class = "Psensor";
            };
            command = "floating enable, move to workspace number 5";
          }
          {
            criteria = {
              app_id = "discord";
            };
            command = "move to workspace number 4";
          }
          {
            criteria = {
              app_id = "Spotify";
            };
            command = "move to workspace number 4";
          }
        ];
      };

      modifier = "Mod4";
      terminal = "kitty";
      bars = [ ];

      input = {
        "type:touchpad" = {
          tap = "enabled";
          dwt = "enabled";
          natural_scroll = "enabled";
          middle_emulation = "enabled";
          accel_profile = "flat";
          click_method = "clickfinger";
        };
        "*" = {
          xkb_layout = "es";
          # xkb_variant = "";
        };
      };

      keybindings = {
        # Window actions
        "Mod4+q" = "kill";

        # Focus
        "Mod4+h" = "focus left";
        "Mod4+j" = "focus down";
        "Mod4+k" = "focus up";
        "Mod4+l" = "focus right";

        "Mod4+Left" = "focus left";
        "Mod4+Down" = "focus down";
        "Mod4+Up" = "focus up";
        "Mod4+Right" = "focus right";

        # Move focused window
        "Mod4+Shift+h" = "move left";
        "Mod4+Shift+j" = "move down";
        "Mod4+Shift+k" = "move up";
        "Mod4+Shift+l" = "move right";

        "Mod4+Shift+Left" = "move left";
        "Mod4+Shift+Down" = "move down";
        "Mod4+Shift+Up" = "move up";
        "Mod4+Shift+Right" = "move right";

        # Split orientation
        "Mod4+Control+h" = "splith";
        "Mod4+Control+v" = "splitv";

        # Modes
        "Mod4+Space" = "fullscreen toggle";
        "Mod4+s" = "layout stacking";
        "Mod4+w" = "layout tabbed";
        "Mod4+o" = "layout toggle split";
        "Mod4+g" = "floating toggle";
        "Mod4+y" = "focus mode_toggle";

        # Focus controls
        "Mod4+Control+p" = "focus parent";
        "Mod4+Control+c" = "focus child";

        # Workspaces
        "Mod4+1" = "workspace number 1";
        "Mod4+2" = "workspace number 2";
        "Mod4+3" = "workspace number 3";
        "Mod4+4" = "workspace number 4";
        "Mod4+5" = "workspace number 5";
        "Mod4+6" = "workspace number 6";
        "Mod4+7" = "workspace number 7";
        "Mod4+8" = "workspace number 8";
        "Mod4+9" = "workspace number 9";
        "Mod4+0" = "workspace number 10";

        "Mod4+Tab" = "workspace next";
        "Mod4+Shift+Tab" = "workspace prev";

        # Moving windows to workspaces
        "Mod4+Shift+1" = "move container to workspace number 1";
        "Mod4+Shift+2" = "move container to workspace number 2";
        "Mod4+Shift+3" = "move container to workspace number 3";
        "Mod4+Shift+4" = "move container to workspace number 4";
        "Mod4+Shift+5" = "move container to workspace number 5";
        "Mod4+Shift+6" = "move container to workspace number 6";
        "Mod4+Shift+7" = "move container to workspace number 7";
        "Mod4+Shift+8" = "move container to workspace number 8";
        "Mod4+Shift+9" = "move container to workspace number 9";
        "Mod4+Shift+0" = "move container to workspace number 10";

        #Configuration
        "Mod4+Shift+r" = "reload";

        # Resize mode
        "Mod4+Return" = "mode resize";

        # Flameshot
        "Print" = "exec flameshot";

        # Music controls
        "XF86AudioPlay" = "exec playerctl play-pause";
        "XF86AudioStop" = "exec playerctl stop";
        "XF86AudioNext" = "exec playerctl next";
        "XF86AudioPrev" = "exec playerctl previous";

        # Brightness, LEDs & fan speed
        "XF86MonBrightnessUp" = "exec brightnessctl set 2%+";
        "XF86MonBrightnessDown" = "exec brightnessctl set 2%-";

        "XF86AudioRaiseVolume" = "exec wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+";
        "XF86AudioLowerVolume" = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
        "XF86AudioMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";

        "XF86KbdBrightnessDown" = "exec asusctl -p";
        "XF86KbdBrightnessUp" = "exec asusctl -n";

        "XF86Launch1" = "exec rog-control-center";
        "XF86Launch4" = "exec asusctl profile next && pkill -RTMIN+8 waybar";

        # Application shortcuts
        ## Terminal and tmux
        "Mod4+t" = "exec kitty tmux";
        "Mod4+Shift+t" = "exec kitty";
        "Mod4+F1" = "exec kitty tmux attach";
        "Mod4+Shift+s" = "exec kitty tmux new-session -A -s music -c ~/Music/2026";

        ## Applications
        "Mod4+b" = "exec firefox";
        "Mod4+Shift+d" = "exec discord";
        "Mod4+Shift+n" = "exec obsidian";
        "Mod4+Shift+v" = "exec virtualbox";
        "Mod4+f" = "exec nautilus";
        "Mod4+Shift+b" = "exec kitty bluetui";

        ## Application launchers
        "Mod4+a" = "exec wofi --show drun";
        "Mod4+d" = "exec wofi --show run";

        ## Wallpapers
        "Mod4+Mod1+1" = "exec ${sway-wallpaper}/bin/sway-wallpaper 1";
        "Mod4+Mod1+2" = "exec ${sway-wallpaper}/bin/sway-wallpaper 2";
        "Mod4+Mod1+3" = "exec ${sway-wallpaper}/bin/sway-wallpaper 3";
        "Mod4+Mod1+4" = "exec ${sway-wallpaper}/bin/sway-wallpaper 4";
        "Mod4+Mod1+5" = "exec ${sway-wallpaper}/bin/sway-wallpaper 5";
        "Mod4+Mod1+6" = "exec ${sway-wallpaper}/bin/sway-wallpaper 6";
        "Mod4+Mod1+7" = "exec ${sway-wallpaper}/bin/sway-wallpaper 7";
        "Mod4+Mod1+r" = "exec ${sway-wallpaper}/bin/sway-wallpaper random";

        ## Session
        "Mod4+Shift+e" = "exec swaymsg exit";
        "Mod4+Escape" =
          "exec swaylock --image /home/mrsandman/Pictures/Backgrounds/nix-wallpaper-binary-black.png --scaling fill";
        "Mod4+Shift+Escape" = "exec systemctl suspend";
        "Mod4+Shift+F4" = "exec systemctl poweroff";

      };

      modes = {
        resize = {
          "h" = "resize shrink width 5 px or 5 ppt";
          "j" = "resize grow height 5 px or 5 ppt";
          "k" = "resize shrink height 5 px or 5 ppt";
          "l" = "resize grow width 5 px or 5 ppt";

          "Left" = "resize shrink width 5 px or 5 ppt";
          "Down" = "resize grow height 5 px or 5 ppt";
          "Up" = "resize shrink height 5 px or 5 ppt";
          "Right" = "resize grow width 5 px or 5 ppt";

          "Return" = "mode default";
          "Escape" = "mode default";
          "Mod4+Return" = "mode default";
        };
      };
    };

    extraConfig = ''
      floating_modifier Mod4
      exec waybar
      exec ${sway-wallpaper}/bin/sway-wallpaper random
    '';
  };

  home.packages = with pkgs; [

    # Sway + Wayland
    waybar
    wofi
    swaylock
    swaybg
    sway-wallpaper
    brightnessctl
    playerctl
    wl-clipboard
  ];
}
