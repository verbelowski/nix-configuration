{ pkgs, vars, ... }: {
  # Module pickup.
  # Reuses my trick from the NixOS side.
  imports = import ../lib/import-modules.nix {
    dir = ../usr/modules;
  };

  # Personal basics.
  # What follows me rather than any hardware.
  home = {
    # Account link.
    # Home Manager has to know whose files it writes.
    username = vars.user.name;
    homeDirectory = "/home/${vars.user.name}";

    # User programs.
    # Nothing extra yet, modules bring their own.
    packages = with pkgs; [ /* ... */ ];

    # Exported values.
    # Waits for anything I add later.
    sessionVariables = { /* ... */ };

    # Mouse theme.
    # Without one, apps may show mismatched or tiny cursors.
    pointerCursor = {
      # Activation switch.
      # Makes every setting below count.
      enable = true;

      # Theme source.
      # Bibata looks clean against dark backgrounds.
      package = pkgs.bibata-cursors;

      # Chosen variant.
      # Stays visible against black.
      name = "Bibata-Modern-Ice";

      # Pointer dimensions.
      # Below the module's default, which looks huge at 1080p.
      size = 24;
    };

    # Version stamp.
    # Matches NixOS exactly.
    inherit (vars) stateVersion;
  };
}
