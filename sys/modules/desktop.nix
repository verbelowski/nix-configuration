{
  # Scrolling compositor.
  # Windows line up within one endless horizontal strip.
  programs.niri = {
    # System integration.
    # Handles parts user settings cannot reach.
    enable = true;

    # Lighter chooser.
    # Avoids pulling in GNOME's manager.
    useNautilus = false;
  };

  # Agent conflict.
  # Prevents two programs claiming one socket.
  services.gnome.gcr-ssh-agent.enable = false; # NOTE: Niri's default SSH agent is replaced by Home Manager's `services.ssh-agent.enable`.
}
