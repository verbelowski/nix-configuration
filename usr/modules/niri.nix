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

      # ---------- Outputs & Window Rules ----------
      # https://niri-wm.github.io/niri/Configuration:-Outputs
      # https://niri-wm.github.io/niri/Configuration:-Window-Rules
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

      # ---------- Key Bindings ----------
      # https://niri-wm.github.io/niri/Configuration:-Key-Bindings
      binds."Mod+T".spawn = "kitty";

      # ---------- Layout ----------
      # https://niri-wm.github.io/niri/Configuration:-Layout
      layout = {
        gaps = 20;
        background-color = "#09090a";

        focus-ring = {
          active-gradient._props = {
            from = "#d00f24";
            to = "#9e0000";
            angle = 135;
          };
          inactive-color = "#00000000";
          urgent-color = "#00000000";
        };

        shadow = {
          on = { };
          color = "#000000a0";
        };

        insert-hint.gradient._props = {
          from = "#d00f2480";
          to = "#8b000040";
          angle = 135;
        };
      };

      # ---------- Miscellaneous ----------
      # https://niri-wm.github.io/niri/Configuration:-Miscellaneous
      prefer-no-csd = { };
      screenshot-path = null;
      clipboard.disable-primary = { };
      hotkey-overlay.skip-at-startup = { };
      blur.saturation = 1.2;
      overview.backdrop-color = "#131215";

      # ---------- Gestures ----------
      # https://niri-wm.github.io/niri/Configuration:-Gestures
      gestures.hot-corners.off = { };

      # ---------- Recent Windows ----------
      # https://niri-wm.github.io/niri/Configuration:-Recent-Windows
      recent-windows = {
        highlight = {
          active-color = "#8b0000cc";
          urgent-color = "#8b0000cc";
          padding = 20;
          corner-radius = 12;
        };

        previews.max-height = 420;
      };
    };
  };
}
