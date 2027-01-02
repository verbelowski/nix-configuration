{
  # Client options.
  # Decides which key goes where.
  programs.ssh = {
    # Managed file.
    # Home Manager writes ~/.ssh/config for me.
    enable = true;

    # No presets.
    # Avoids implicit values which are being phased out.
    enableDefaultConfig = false;

    # GitHub entry.
    # Covers my one remote using this protocol.
    settings."github.com" = {
      # Fixed login.
      # My key tells GitHub who I am, not this name.
      User = "git";

      # Auth key.
      # Differs from my signing pair.
      IdentityFile = "~/.ssh/id_ed25519_auth";

      # Single key.
      # Prevents extra identities from confusing servers.
      IdentitiesOnly = true;

      # Cached passphrase.
      # One unlock lasts for my whole session.
      AddKeysToAgent = "yes";
    };
  };

  # Key holder.
  # Replaces GNOME's agent.
  services.ssh-agent.enable = true;
}
