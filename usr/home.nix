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

    # Mouse cursor.
    # Personalize its on-screen look.
    pointerCursor = {
      # Activation state.
      # Generate the required configuration.
      enable = true;

      # Theme source.
      # Install the Bibata collection.
      package = pkgs.bibata-cursors;

      # Color variant.
      # Select the white Modern style.
      name = "Bibata-Modern-Ice";

      # Pointer dimensions.
      # Follow the Niri default.
      size = 24;
    };

    # State compatibility.
    # Match the NixOS release of the first installation.
    inherit (vars) stateVersion;
  };
}
