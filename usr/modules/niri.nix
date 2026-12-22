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
    settings = { /* ... */ };
  };
}
