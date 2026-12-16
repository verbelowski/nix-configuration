{
  # Niri configuration.
  # Manage the scrollable-tiling compositor.
  wayland.windowManager.niri = {
    # Activation state.
    # Enable the Niri compositor.
    enable = true;

    # Default bindings.
    # Include the keybindings shipped with the package.
    enableDefaultConfig = true;

    # Portal ownership.
    # Defer package selection to the NixOS module.
    portalPackage = null;

    # Niri settings.
    # Declare compositor preferences and keybindings.
    settings = { };
  };
}
