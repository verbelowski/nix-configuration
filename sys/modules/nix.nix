{
  # Nix configuration.
  # Set up package management and store maintenance.
  nix = {
    # Legacy channels.
    # Use flake inputs instead.
    channel.enable = false;

    # Garbage collection.
    # Remove unused store paths automatically.
    gc = {
      # Scheduled runs.
      # Enable the systemd timer.
      automatic = true;

      # Cleanup schedule.
      # Run the task every Wednesday.
      dates = "Wed 03:00"; # NOTE: Missed garbage collection runs are triggered on the next boot because `persistent` defaults to `true`.

      # Retention policy.
      # Delete generations older than 14 days.
      options = "--delete-older-than 14d";
    };

    # Nix runtime settings.
    # Configure build and storage policies.
    settings = {
      # Experimental features.
      # Activate the modern CLI and flake support.
      experimental-features = [ "nix-command" "flakes" ];

      # Connection timeout.
      # Abort attempts after five seconds.
      connect-timeout = 5;

      # Local fallback.
      # Build from source when binary substitutes fail.
      fallback = true;

      # Dirty tree warnings.
      # Hide notices about modified Git repositories.
      warn-dirty = false;

      # Store optimization.
      # Replace duplicate files with hard links.
      auto-optimise-store = true;

      # Minimum free space.
      # Trigger garbage collection below 128 MB.
      min-free = 128000000;

      # Maximum free space.
      # Reclaim space until 1 GB is available.
      max-free = 1000000000;
    };
  };

  # Unfree software.
  # Accept packages with proprietary licenses.
  nixpkgs.config.allowUnfree = true;

  # Local manual.
  # Skip generating the bundled NixOS documentation.
  documentation.nixos.enable = false;
}
