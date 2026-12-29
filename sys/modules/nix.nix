{
  # Daemon settings.
  # Controls how builds run.
  nix = {
    # Flakes only.
    # Avoids mixups from having rival package sources.
    channel.enable = false;

    # Trash collection.
    # Old generations pile up quickly on a small drive.
    gc = {
      # Unattended runs.
      # I would never remember doing it by hand.
      automatic = true;

      # Midweek slot.
      # Keeps clear of Sunday's upgrade.
      dates = "Wed 03:00"; # NOTE: Missed garbage collection runs are triggered on the next boot because `persistent` defaults to `true`.

      # Retention window.
      # Enough days to roll back after noticing a problem.
      options = "--delete-older-than 14d";
    };

    # Daemon options.
    # Ends up inside nix.conf.
    settings = {
      # Modern commands.
      # Unlocks features my repository depends on.
      experimental-features = [ "nix-command" "flakes" ];

      # Impatient downloads.
      # Gives up quickly on unreachable caches.
      connect-timeout = 5;

      # Compile anyway.
      # Slow compiling is better than a failed update.
      fallback = true;

      # Quiet tree.
      # Dirty repository warnings are noise mid edit.
      warn-dirty = false;

      # Hard links.
      # Identical files get stored once, which saves room.
      auto-optimise-store = true;

      # Minimum space.
      # Triggers cleanup below 128 MB.
      min-free = 128000000;

      # Target space.
      # Deletion stops once about 1 GB is available.
      max-free = 1000000000;
    };
  };

  # Closed licenses.
  # Allows proprietary software I rely on.
  nixpkgs.config.allowUnfree = true;

  # Trimmed extras.
  # Man pages are enough for me.
  documentation = {
    doc.enable = false;
    info.enable = false;
  };
}
