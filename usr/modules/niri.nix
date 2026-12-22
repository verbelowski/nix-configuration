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

    # Niri settings.
    # Declare compositor preferences and keybindings.
    settings = {
      input = {
        keyboard = {
          xkb.layout = "pl";
          repeat-delay = 250;
          repeat-rate = 30;
        };

        mouse = {
          accel-profile = "flat";
          accel-speed = 0.0;
        };

        focus-follows-mouse = { };
      };

      # TODO: More soon...
    };
  };
}
