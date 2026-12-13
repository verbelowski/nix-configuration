{ ... }: {
  # Systemd configuration.
  # Tune policies for low memory, crashes, and logs.
  systemd = {
    # Memory protection.
    # Watch system and user slices.
    oomd = {
      enableSystemSlice = true;
      enableUserSlices = true;
    };

    # Core dumps.
    # Skip storing memory images of failed processes on disk.
    coredump.enable = false;
  };

  # Journal configuration.
  # Set log storage and retention limits.
  services.journald.settings.Journal = {
    # Storage mode.
    # Keep logs in memory only.
    Storage = "volatile";

    # Runtime limits.
    # Cap journal size and individual files.
    RuntimeMaxUse = "500M";
    RuntimeMaxFileSize = "50M";
  };
}
