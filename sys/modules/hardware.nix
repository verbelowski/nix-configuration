{
  # Hardware configuration.
  # Manage drivers and device-specific settings.
  hardware = {
    # Processor microcode.
    # Load Intel CPU updates at boot.
    cpu.intel.updateMicrocode = true;

    # Device firmware.
    # Install all redistributable packages.
    enableRedistributableFirmware = true;

    # Graphics support.
    # Provide hardware-accelerated rendering.
    graphics = {
      # Activation state.
      # Enable the OpenGL and Vulkan runtime.
      enable = true;

      # Legacy libraries.
      # Include 32-bit builds for games and Wine.
      enable32Bit = true;
    };

    # NVIDIA graphics.
    # Configure the driver and its features.
    nvidia = {
      # Kernel modules.
      # Use NVIDIA's open-source implementation.
      open = true; # NOTE: The driver version defaults to `stable` unless `datacenter.enable` is set.

      # Control panel.
      # Disable the NVIDIA settings utility.
      nvidiaSettings = false;

      # Sleep recovery.
      # Preserve video memory across suspend and resume.
      powerManagement.enable = true;

      # Persistence daemon.
      # Keep the GPU initialized between workloads.
      nvidiaPersistenced = true;
    };
  };

  # System services.
  # Run background processes and desktop components.
  services = {
    # Graphics drivers.
    # Select NVIDIA for GPU acceleration.
    xserver.videoDrivers = [ "nvidia" ];

    # Key remapping.
    # Handle keyboard input through a background daemon.
    keyd = {
      # Service activation.
      # Launch the key remapping daemon.
      enable = true;

      # Default profile.
      # Group key bindings in a single configuration.
      keyboards.default = {
        # Device matching.
        # Assign the profile to all keyboards.
        ids = [ "*" ];

        # Caps lock.
        # Emit a full tap on press to avoid delayed unlocking.
        settings.main.capslock = "macro2(0, 0, capslock)";
      };
    };

    # Authentication agent.
    # Prevent GNOME Keyring from managing SSH keys.
    gnome.gcr-ssh-agent.enable = false; # NOTE: Niri's default SSH agent is replaced by Home Manager's `services.ssh-agent.enable`.
  };

  # System programs.
  # Control desktop applications and gaming tools.
  programs = {
    # Wayland compositor.
    # Set up the Niri session.
    niri = {
      # Program activation.
      # Start the Niri compositor.
      enable = true;

      # File selection.
      # Choose GTK instead of Nautilus.
      useNautilus = false;
    };

    # Game performance.
    # Optimize system behavior during gameplay.
    gamemode = {
      # Program activation.
      # Switch on automatic tuning.
      enable = true; # NOTE: GameMode switches the CPU governor to `performance` during gameplay.

      # Runtime overrides.
      # Specify the values applied while GameMode is active.
      settings.general = {
        # Scheduler boost.
        # Raise the priority of game processes.
        renice = 10;

        # Screen saver.
        # Allow it to start during gameplay.
        inhibit_screensaver = 0; # NOTE: No screen saver is used, so `inhibit_screensaver` remains disabled.

        # Split-lock protection.
        # Maintain the kernel mitigation during gameplay.
        disable_splitlock = 0; # NOTE: The `kernel.split_lock_mitigate` mitigation remains active during gameplay.
      };
    };
  };
}
