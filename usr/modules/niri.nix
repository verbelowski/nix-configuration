{
  # Window manager.
  # Adds my personal layer over that compositor.
  wayland.windowManager.niri = {
    # Generated file.
    # Builds config.kdl from these attributes.
    enable = true;

    # Stock fallback.
    # Borrows upstream shortcuts until my bindings exist.
    enableDefaultConfig = true;

    # Portals elsewhere.
    # Skips another copy, as NixOS already ships one.
    portalPackage = null;

    # Personal tweaks.
    # Each banner links the wiki page I followed.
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

      _children = [
        # ---------- Outputs ----------
        # https://niri-wm.github.io/niri/Configuration:-Outputs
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

        # ---------- Window Rules ----------
        # https://niri-wm.github.io/niri/Configuration:-Window-Rules
        {
          window-rule = {
            geometry-corner-radius = 12;
            clip-to-geometry = true;
            draw-border-with-background = false;
            background-effect.blur = true;
          };
        }
        {
          window-rule = {
            match._props.is-floating = true;
            background-effect.xray = false;
          };
        }
      ];

      # ---------- Layout ----------
      # https://niri-wm.github.io/niri/Configuration:-Layout
      layout = {
        gaps = 20;
        center-focused-column = "on-overflow";
        background-color = "#0d0809";

        focus-ring = {
          width = 2;
          active-gradient._props = { from = "#950000"; to = "#45080a"; angle = 135; };
          inactive-color = "#00000000";
          urgent-color = "#decce1";
        };

        shadow = {
          on = { };
          color = "#000000a0";
        };

        /* ... */
      };

      # ---------- Miscellaneous ----------
      # https://niri-wm.github.io/niri/Configuration:-Miscellaneous
      prefer-no-csd = { };

      screenshot-path = null;

      hotkey-overlay.skip-at-startup = { };

      blur.saturation = 1.2;

      # ---------- Gestures ----------
      # https://niri-wm.github.io/niri/Configuration:-Gestures
      gestures.hot-corners.off = { };
    };
  };
}
