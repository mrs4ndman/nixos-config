{ pkgs, ... }:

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

      fonts = {
        names = [ "JetBrainsMono Nerd Font" ];
        size = 11.0;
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

        # Brightness, LEDs & fan speed
        "XF86MonBrightnessUp" = "exec brightnessctl set 2%+";
        "XF86MonBrightnessDown" = "exec brightnessctl set 2%-";

        "XF86AudioRaiseVolume" = "exec wpctl set-volume -1 1.0 @DEFAULT_AUDIO_SINK@ 5%+";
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

        ## Session
        "Mod4+Shift+e" = "exec swaymsg exit";
        "Mod4+Escape" = "exec swaylock";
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
    '';
  };

  home.packages = with pkgs; [

    # Sway + Wayland
    waybar
    wofi
    swaylock
    swaybg
    brightnessctl
    playerctl
    wl-clipboard
  ];
}
