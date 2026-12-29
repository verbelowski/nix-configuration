{
  # Realtime scheduling.
  # Helps PipeWire avoid crackling under load.
  security.rtkit.enable = true;

  # Modern audio stack.
  # One daemon covers both old and new applications.
  services.pipewire = {
    # Audio daemon.
    # Nothing makes noise without it.
    enable = true;

    # ALSA bridge.
    # Shares output even with direct kernel access.
    alsa = {
      # Compatibility layer.
      # Without this, such apps play nothing.
      enable = true;

      # Older games.
      # Provides matching libraries for 32 bit code.
      support32Bit = true;
    };

    # Pulse replacement.
    # Most desktop software expects that protocol.
    pulse.enable = true;
  };
}
