{ vars, ... }: {
  # Nix configuration.
  # Control package management and store maintenance.
  nix = {
    # Legacy channels.
    # Rely on flake inputs instead.
    channel.enable = false;

    # Garbage collection.
    # Remove unused store paths automatically.
    gc = {
      # Scheduled runs.
      # Enable the systemd timer.
      automatic = true;

      # Cleanup schedule.
      # Run the task every Wednesday.
      dates = "Wed 03:00"; # NOTE: `persistent` defaults to `true`, so missed runs are triggered on next boot.

      # Retention policy.
      # Delete generations older than 14 days.
      options = "--delete-older-than 14d";
    };

    # Nix settings.
    # Configure command behavior and store operations.
    settings = {
      # Experimental features.
      # Activate the modern CLI and flake support.
      experimental-features = [ "nix-command" "flakes" ];

      # Trusted users.
      # Grant the main user elevated Nix daemon privileges.
      trusted-users = [ vars.user.name ];

      # Connection timeout.
      # Abort attempts after five seconds.
      connect-timeout = 5;

      # Build fallback.
      # Allow local builds when substituters are unavailable.
      fallback = true;

      # Binary caches.
      # Use the Nix Community cache.
      substituters = [ "https://nix-community.cachix.org" ];

      # Cache verification.
      # Trust the Nix Community signing key.
      trusted-public-keys = [ "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=" ];

      # Dirty tree warnings.
      # Hide notices about modified source trees.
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
