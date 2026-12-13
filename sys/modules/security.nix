{ ... }: {
  # Security configuration.
  # Enforce system-wide protection measures.
  security = {
    # Privilege escalation.
    # Configure administrative access through sudo.
    sudo = {
      # Password authentication.
      # Allow wheel group members to run commands without a prompt.
      wheelNeedsPassword = false;

      # Execution restrictions.
      # Limit sudo access to wheel group members.
      execWheelOnly = true;
    };

    # Image integrity.
    # Prevent replacing the running kernel.
    protectKernelImage = true; # NOTE: This option appends `nohibernate` to `boot.kernelParams` and disables `kexec_load`.
  };
}
