{
  # Device support.
  # Covers everything inside this case.
  hardware = {
    # Processor fixes.
    # Applies patches that my firmware may lack.
    cpu.intel.updateMicrocode = true;

    # Vendor files.
    # Some wireless chips stay dead without them.
    enableRedistributableFirmware = true;

    # Rendering stack.
    # Provides drivers for accelerated drawing.
    graphics = {
      # Baseline requirement.
      # Enables anything that draws on screen.
      enable = true;

      # Legacy titles.
      # Many Steam games still expect 32 bit libraries.
      enable32Bit = true;
    };

    # Graphics card.
    # My RTX 3060 needs a few choices spelled out.
    nvidia = {
      # Kernel modules.
      # Follows NVIDIA's advice for newer cards.
      open = true; # NOTE: The driver version defaults to `stable` unless `datacenter.enable` is set.

      # Unused panel.
      # Targets X11, which I do not run.
      nvidiaSettings = false;

      # Suspend protection.
      # Avoids corrupted windows after waking.
      powerManagement.enable = true;

      # Loaded driver.
      # Its state is kept even when nothing uses the card.
      nvidiaPersistenced = true;
    };
  };

  # Hardware daemons.
  # Runs programs for whatever is plugged in.
  services = {
    # Proprietary driver.
    # Wayland needs it too, despite that X server naming.
    xserver.videoDrivers = [ "nvidia" ];

    # Key remapper.
    # Operates beneath Niri, so consoles benefit too.
    keyd = {
      # Delay workaround.
      # Prevents accidental capitals from late releases.
      enable = true;

      # Keyboard profile.
      # One section is enough for my needs.
      keyboards.default = {
        # Every keyboard.
        # No edits needed after hardware swaps.
        ids = [ "*" ];

        # Instant toggle.
        # Sends full keystrokes once I hit this key.
        settings.main.capslock = "macro2(0, 0, capslock)";
      };
    };

    # Battery status.
    # Lets Noctalia display levels from wireless devices.
    upower.enable = true;
  };
}
