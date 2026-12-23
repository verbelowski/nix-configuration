{
  # Niri configuration.
  # Manage the scrollable-tiling compositor.
  wayland.windowManager.niri = {
    # Program activation.
    # Enable the Niri session.
    enable = true;

    # Default bindings.
    # Include the keybindings shipped with the package.
    enableDefaultConfig = true;

    # Portal ownership.
    # Use the package selected by the NixOS module.
    portalPackage = null;

    # Session preferences.
    # Define how the desktop looks and behaves.
    settings = {
      # Input devices.
      # Configure the keyboard and mouse.
      input = {
        keyboard = {
          xkb.layout = "pl";
          repeat-delay = 250;
          repeat-rate = 30;
        };

        mouse.accel-profile = "flat";
        focus-follows-mouse._props.max-scroll-amount = "0%";

        disable-power-key-handling = { };
      };

      # Monitor layouts.
      # Arrange both screens and allow VRR on demand.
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

      # Screen corners.
      # Disable the overview shortcut.
      gestures.hot-corners.off = { };
    };
  };
}
