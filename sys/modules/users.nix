{ pkgs, vars, ... }: {
  # Account basics.
  # Defines who can log in.
  users = {
    # Friendlier shell.
    # Covers any login I add later.
    defaultUserShell = pkgs.zsh;

    # Primary user.
    # Name comes from my shared file.
    users.${vars.user.name} = {
      # Human account.
      # Creates my everyday login with its own home.
      isNormalUser = true;

      # Display name.
      # Gives my login a friendlier label.
      description = vars.capitalize vars.user.name;

      # Group memberships.
      # Adds extra rights for daily tasks.
      extraGroups = [ "wheel" "networkmanager" "gamemode" ];
    };
  };

  # System registration.
  # Mandatory for anyone using it at login.
  programs.zsh.enable = true;
}
