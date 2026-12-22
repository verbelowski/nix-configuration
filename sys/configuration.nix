{ pkgs, vars, ... }: {
  # Module imports.
  # Load each file from the system directory.
  imports = import ../lib/import-modules.nix {
    dir = ../sys/modules;
  };

  # System configuration.
  # Provide software and machine-wide settings.
  environment = {
    # Installed software.
    # Make selected tools and applications available.
    systemPackages = with pkgs; [ /* ... */ ];

    # Session environment.
    # Export variables for all users at login.
    sessionVariables = {
      # Driver selection.
      # Use NVDEC for hardware video decoding.
      LIBVA_DRIVER_NAME = "nvidia"; # NOTE: The `nvidia-vaapi-driver` package translates VA-API calls, without encoding support.
    };
  };

  # System maintenance.
  # Configure automatic upgrades and state compatibility.
  system = {
    # Automatic upgrades.
    # Rebuild the system from the remote flake.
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
      dates = "Sun 06:00"; # NOTE: Missed upgrade runs are triggered on the next boot because `persistent` defaults to `true`.

      # Flake target.
      # Select the configuration to upgrade.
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
