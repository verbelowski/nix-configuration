{ config, ... }: {
  # Hyprland configuration.
  # Manage the Wayland compositor.
  wayland.windowManager.hyprland = {
    # Activation state.
    # Enable the Hyprland compositor.
    enable = true;

    # Package ownership.
    # Defer both packages to the NixOS module.
    package = null;
    portalPackage = null;

    # Service integration.
    # Disable Home Manager's systemd units.
    systemd.enable = false; # NOTE: This setting prevents conflicts with `programs.hyprland.withUWSM`.

    # Hyprland settings.
    # Declare compositor preferences and keybindings.
    settings = { };
  };

  # Variable forwarding.
  # Pass Home Manager variables to the Wayland session manager.
  xdg.configFile."uwsm/env".source = "${config.home.sessionVariablesPackage}/etc/profile.d/hm-session-vars.sh";
}
