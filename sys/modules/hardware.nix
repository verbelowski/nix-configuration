{
  # Hardware configuration.
  # Enable drivers and device-specific settings.
  hardware = {
    # Processor microcode.
    # Apply Intel CPU fixes at boot.
    cpu.intel.updateMicrocode = true;

    # Device firmware.
    # Install all redistributable packages.
    enableRedistributableFirmware = true;

    # Graphics support.
    # Provide hardware-accelerated rendering.
    graphics = {
      # Activation state.
      # Turn on the OpenGL and Vulkan runtime.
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
      open = true; # NOTE: The driver version defaults to `stable` unless `datacenter.enable` is `true`.

      # Settings utility.
      # Disable the graphical NVIDIA configuration tool.
      nvidiaSettings = false;

      # Sleep recovery.
      # Preserve video memory across suspend and resume.
      powerManagement.enable = true;

      # Persistence daemon.
      # Keep the GPU initialized between workloads.
      nvidiaPersistenced = true;
    };
  };

  # Display driver.
  # Load the NVIDIA modules.
  services.xserver.videoDrivers = [ "nvidia" ];

  # Desktop programs.
  # Install the graphical environment and gaming tools.
  programs = {
    # Wayland compositor.
    # Set up the Hyprland session.
    hyprland = {
      # Activation state.
      # Enable the Hyprland compositor.
      enable = true;

      # Session management.
      # Launch Hyprland through the UWSM.
      withUWSM = true;
    };

    # Game performance.
    # Optimize system behavior during gameplay.
    gamemode = {
      # Activation state.
      # Switch on automatic tuning.
      enable = true; # NOTE: GameMode switches the CPU governor to `performance` during gameplay.

      # Runtime overrides.
      # Set the values applied while GameMode is active.
      settings.general = {
        # Scheduler boost.
        # Raise the priority of game processes.
        renice = 10;

        # Screen saver.
        # Allow it to start during gameplay.
        inhibit_screensaver = 0;

        # Split-lock protection.
        # Keep the kernel mitigation active.
        disable_splitlock = 0; # NOTE: `kernel.split_lock_mitigate` is not disabled during gameplay.
      };
    };
  };
}
