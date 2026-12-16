{
  # Security configuration.
  # Enforce system-wide protection measures.
  security = {
    # Execution restrictions.
    # Limit sudo access to wheel group members.
    sudo.execWheelOnly = true;

    # Image integrity.
    # Prevent replacing the running kernel.
    protectKernelImage = true; # NOTE: This option appends `nohibernate` to `boot.kernelParams` and disables `kexec_load`.
  };
}
