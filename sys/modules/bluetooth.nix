{
  # Wireless peripherals.
  # Supports devices without cables.
  hardware.bluetooth = {
    # Radio stack.
    # BlueZ has to run before anything can pair.
    enable = true;

    # Idle adapter.
    # Waits until I actually need it.
    powerOnBoot = false;

    # Daemon tweaks.
    # Passes options into BlueZ's main.conf file.
    settings.General = {
      # Battery reports.
      # Unlocks charge levels on some devices.
      Experimental = true;

      # Quicker reconnects.
      # Costs extra power, which desktops can spare.
      FastConnectable = true;
    };
  };
}
