{ pkgs, vars, ... }: {
  # User configuration.
  # Set defaults for accounts and login shells.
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
      # Provide the account's display name.
      description = vars.capitalize vars.user.name;

      # Group membership.
      # Add the user to the required system groups.
      extraGroups = [ "wheel" "networkmanager" "gamemode" ];
    };
  };

  # Shell integration.
  # Enable Zsh system-wide.
  programs.zsh.enable = true;
}
