{ pkgs, vars, ... }: {
  # Automatic loading.
  # Picks up new files without manual imports.
  imports = import ../lib/import-modules.nix {
    dir = ../sys/modules;
  };

  # Common surroundings.
  # Provides basics across the whole machine.
  environment = {
    # Extra software.
    # Nothing yet, most programs have dedicated modules.
    systemPackages = with pkgs; [ /* ... */ ];

    # Login exports.
    # Sets values before apps start.
    sessionVariables = {
      # Video decoding.
      # Selects my libva driver for smooth playback.
      LIBVA_DRIVER_NAME = "nvidia"; # NOTE: The `nvidia-vaapi-driver` package translates VA-API calls, without encoding support.
    };
  };

  # Self maintenance.
  # How the OS keeps itself current.
  system = {
    # Hands off updates.
    # Security fixes arrive without my attention.
    autoUpgrade = {
      # Weekly refresh.
      # Hands this boring job to systemd.
      enable = true;

      # Locked inputs.
      # Versions pinned by flake.lock, never channels.
      upgrade = false;

      # Deferred activation.
      # Changes wait for a reboot, nothing restarts midway.
      operation = "boot";

      # Quiet hour.
      # Avoids colliding with anything important.
      dates = "Sun 06:00"; # NOTE: Missed upgrade runs are triggered on the next boot because `persistent` defaults to `true`.

      # Remote source.
      # Merged dependency updates arrive without local pulls.
      flake = "github:verbelowski/nix-configuration#${vars.hostname}";

      # Verbose journal.
      # When a builds fails unattended, I want its full output.
      flags = [ "--print-build-logs" ];
    };

    # Compatibility marker.
    # Protects old state across migrations.
    inherit (vars) stateVersion;
  };
}
