{ ... }: {
  # SSH configuration.
  # Define remote connections and authentication.
  programs.ssh = {
    # Activation state.
    # Enable the SSH client.
    enable = true;

    # Host defaults.
    # Disable Home Manager's predefined SSH entries.
    enableDefaultConfig = false;

    # GitHub settings.
    # Configure authentication for the remote host.
    settings."github.com" = {
      # Remote user.
      # Use GitHub's SSH account.
      User = "git";

      # Authentication identity.
      # Specify the private key for GitHub connections.
      IdentityFile = "~/.ssh/id_ed25519_auth";

      # Key selection.
      # Use only the explicitly configured identity files.
      IdentitiesOnly = true;

      # Agent integration.
      # Load the authentication key into the SSH agent when used.
      AddKeysToAgent = "yes";
    };
  };

  # Background service.
  # Run an SSH agent for managing private keys.
  services.ssh-agent.enable = true;
}
