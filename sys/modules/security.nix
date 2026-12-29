{
  # Privilege limits.
  # Adds restrictions with little daily cost.
  security = {
    # Narrower access.
    # Stops other accounts from exploiting its bugs.
    sudo.execWheelOnly = true;

    # Frozen system.
    # Blocks swapping images, even for root.
    protectKernelImage = true; # NOTE: This option appends `nohibernate` to `boot.kernelParams` and disables `kexec_load`.
  };
}
