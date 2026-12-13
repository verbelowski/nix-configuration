{ pkgs, vars, ... }: {
  # Module imports.
  # Load every module from the user directory.
  imports = import ../lib/import-modules.nix {
    dir = ../usr/modules;
  };

  # Home configuration.
  # Provide user-specific software and session settings.
  home = {
    # User identity.
    # Assign the home directory and account name.
    username = vars.user.name;
    homeDirectory = "/home/${vars.user.name}";

    # Installed software.
    # Make selected tools and applications available.
    packages = with pkgs; [ ];

    # Session environment.
    # Define values inherited by user sessions.
    sessionVariables.NIXOS_OZONE_WL = "1";

    # State compatibility.
    # Match the NixOS release of the first installation.
    stateVersion = vars.stateVersion;
  };
}
