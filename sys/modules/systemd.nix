{
  # Service manager.
  # Prepares my system for rough moments.
  systemd = {
    # Pressure relief.
    # Frees memory before everything freezes.
    oomd = {
      enableSystemSlice = true;
      enableUserSlices = true;
    };

    # No snapshots.
    # Memory images may contain secrets.
    coredump.enable = false;
  };

  # Log storage.
  # Controls where my journal lives.
  services.journald.settings.Journal = {
    # Memory only.
    # Trades history for less disk wear.
    Storage = "volatile";

    # Size caps.
    # Prevents noisy services from eating memory.
    RuntimeMaxUse = "500M";
    RuntimeMaxFileSize = "50M";
  };
}
