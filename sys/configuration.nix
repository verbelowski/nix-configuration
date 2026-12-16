{ pkgs, vars, ... }: {
  # Module imports.
  # Load every module from the system directory.
  imports = import ../lib/import-modules.nix {
    dir = ../sys/modules;
  };

  # Environment configuration.
  # Provide system-wide software and session settings.
  environment = {
    # Installed software.
    # Make selected tools and applications available.
    systemPackages = with pkgs; [ ];

    # Session environment.
    # Define values inherited by system sessions.
    sessionVariables = {
      # Driver selection.
      # Use NVIDIA for hardware video acceleration.
      LIBVA_DRIVER_NAME = "nvidia"; # TODO: Keep this attribute set for future additions.
    };
  };

  # System maintenance.
  # Manage update scheduling and release tracking.
  system = {
    # Automatic upgrades.
    # Rebuild the system from the remote flake on a schedule.
    autoUpgrade = {
      # Activation state.
      # Enable the systemd timer.
      enable = true;

      # Upgrade mode.
      # Build with the inputs pinned in the lock file.
      upgrade = false;

      # Deployment timing.
      # Stage the new generation for the next restart.
      operation = "boot";

      # Execution schedule.
      # Run the job every Sunday.
      dates = "Sun 06:00"; # NOTE: `persistent` defaults to `true`, so missed runs are triggered on next boot.

      # Flake target.
      # Specify the configuration to upgrade.
      flake = "github:verbelowski/nix-configuration#${vars.hostname}";

      # Compiler output.
      # Print full logs while building.
      flags = [ "--print-build-logs" ];
    };

    # State compatibility.
    # Match the NixOS release of the first installation.
    inherit (vars) stateVersion;
  };
}
