{ pkgs, vars, ... }: {
  # User configuration.
  # Specify account and shell preferences.
  users = {
    # Default shell.
    # Use Zsh for users without an explicit choice.
    defaultUserShell = pkgs.zsh;

    # Primary account.
    # Create the main interactive user.
    users.${vars.user.name} = {
      # Account type.
      # Make this a regular, non-system user.
      isNormalUser = true;

      # User description.
      # Set the display name for the account.
      description = vars.capitalize vars.user.name;

      # Group membership.
      # Assign this user additional system privileges.
      extraGroups = [ "wheel" "networkmanager" "gamemode" ];
    };
  };

  # Shell integration.
  # Enable Zsh system-wide.
  programs.zsh.enable = true;
}
