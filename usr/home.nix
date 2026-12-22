{ pkgs, vars, ... }: {
  # Module imports.
  # Load each file from the user directory.
  imports = import ../lib/import-modules.nix {
    dir = ../usr/modules;
  };

  # User configuration.
  # Provide software and account-wide settings.
  home = {
    # Account identity.
    # Set the user name and home directory.
    username = vars.user.name;
    homeDirectory = "/home/${vars.user.name}";

    # Installed software.
    # Make selected tools and applications available.
    packages = with pkgs; [ /* ... */ ];

    # Session environment.
    # Export variables for the main user at login.
    sessionVariables = { /* ... */ };

    # State compatibility.
    # Match the NixOS release of the first installation.
    inherit (vars) stateVersion;
  };
}
