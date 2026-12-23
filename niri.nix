 { config, lib, pkgs, ... }:

{
  programs.niri = {
    settings = {

      prefer-no-csd = true;

      input = {
        keyboard.xkb.layout = "us";

        touchpad = {
          tap = true;
          natural-scroll = false;
          click-method = "button-areas";
        };
      };

      layout = {
        gaps = 16;
        always-center-single-column = true;

        focus-ring = {
          enable = false;
          width = 1;
          active.color = "#7fc8ff";
          inactive.color = "#505050";
          urgent.color = "#9b0000";
        };


        struts = {
          left = 0;
          right = 0;
          top = 0;
          bottom = 0;
        };
      };

      workspaces = {
        "1" = {};
        "2" = {};
        "3" = {};
        "4" = {};
        "5" = {};
      };

      spawn-at-startup = [
        { command = [ "waybar" ]; }
        { command = [ "mako" ]; }
        { command = [ "swww-daemon" ];}
        { command = [ "swww" "img" "/home/mz/Downloads/wallhaven-oggvw9.jpg"]; }
      ];

      binds = with config.lib.niri.actions; {

        #
        # Applications
        #
        "Mod+Return".action = spawn "kitty";
        "Mod+T".action = spawn "kitty";
        "Mod+D".action = spawn "wofi" "--show" "drun";
        "Mod+E".action = spawn "thunar";
        "Mod+B".action = spawn "librewolf";

        #
        # Session
        #
        "Mod+Q".action = close-window;
        "Mod+Shift+Q".action = quit;

        "Mod+Ctrl+L".action =
          spawn "swaylock" "-f" "-c" "#9b0000";

        #"Mod+Shift+C".action = reload-config;

        #
        # Navigation
        #
        "Mod+H".action = focus-column-left;
        "Mod+J".action = focus-window-down;
        "Mod+K".action = focus-window-up;
        "Mod+L".action = focus-column-right;
        #
        # Move windows
        #
        "Mod+Shift+H".action = move-column-left;
        "Mod+Shift+J".action = move-window-down;
        "Mod+Shift+K".action = move-window-up;
        "Mod+Shift+L".action = move-column-right;

        #
        # Layout
        #
        "Mod+F".action = maximize-column;
        "Mod+Shift+F".action = fullscreen-window;
        "Mod+C".action = center-column;

        #
        # Floating
        #
        "Mod+V".action = toggle-window-floating;

        #
        # Workspaces
        #
        "Mod+1".action = focus-workspace "1";
        "Mod+2".action = focus-workspace "2";
        "Mod+3".action = focus-workspace "3";
        "Mod+4".action = focus-workspace "4";
        "Mod+5".action = focus-workspace "5";

        #
        # Audio
        #
        "XF86AudioRaiseVolume".action =
          spawn "pactl" "set-sink-volume" "@DEFAULT_SINK@" "+5%";

        "XF86AudioLowerVolume".action =
          spawn "pactl" "set-sink-volume" "@DEFAULT_SINK@" "-5%";

        "XF86AudioMute".action =
          spawn "pactl" "set-sink-mute" "@DEFAULT_SINK@" "toggle";

        #
        # Brightness
        #
        "XF86MonBrightnessUp".action =
          spawn "brightnessctl" "set" "+5%";

        "XF86MonBrightnessDown".action =
          spawn "brightnessctl" "set" "5%-";
      };
    };
  };
}
