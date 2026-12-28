{
  # ...
  # ...
  wayland.windowManager.niri = {
    # ...
    # ...
    enable = true;

    # ...
    # ...
    enableDefaultConfig = true;

    # ...
    # ...
    portalPackage = null;

    # ...
    # ...
    settings = {
      # ---------- Input ----------
      # https://niri-wm.github.io/niri/Configuration:-Input
      input = {
        keyboard = {
          xkb.layout = "pl";
          repeat-delay = 250;
          repeat-rate = 30;
        };

        mouse.accel-profile = "flat";

        disable-power-key-handling = { };
        workspace-auto-back-and-forth = { };

        focus-follows-mouse._props.max-scroll-amount = "0%";
      };

      # ---------- Outputs ----------
      # https://niri-wm.github.io/niri/Configuration:-Outputs
      _children = [
        {
          output = {
            _args = [ "DP-1" ];
            mode = "1920x1080@179.998";
            position._props = { x = 1080; y = 0; };
            variable-refresh-rate._props.on-demand = true;
            focus-at-startup = { };
          };
        }
        {
          output = {
            _args = [ "HDMI-A-1" ];
            mode = "1920x1080@74.986";
            transform = "90";
            position._props = { x = 0; y = -420; };
            layout.default-column-width.proportion = 1.0;
          };
        }
      ];

      # ---------- Layout ----------
      # https://niri-wm.github.io/niri/Configuration:-Layout
      layout = {
        gaps = 20;
        default-column-width.proportion = 1.0;
        background-color = "#0d0809";

        focus-ring = {
          width = 2;
          active-color = "#45080a";
          inactive-color = "#00000000";
          urgent-color = "#9f929e";
        };

        border.off = { };
      };

      # ---------- Miscellaneous ----------
      # https://niri-wm.github.io/niri/Configuration:-Miscellaneous
      prefer-no-csd = { };

      screenshot-path = null;

      hotkey-overlay.skip-at-startup = { };

      # ---------- Window Rules ----------
      # https://niri-wm.github.io/niri/Configuration:-Window-Rules
      window-rule = {
        geometry-corner-radius = 12;
        clip-to-geometry = true;
        draw-border-with-background = false;
      };

      # ---------- Gestures ----------
      # https://niri-wm.github.io/niri/Configuration:-Gestures
      gestures.hot-corners.off = { };
    };
  };
}
