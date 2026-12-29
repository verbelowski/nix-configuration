{ vars, ... }: {
  # Virtual terminals.
  # What I see before Niri starts or when it crashes.
  console = {
    # Polish characters.
    # Native letters must work outside graphics too.
    font = "Lat2-Terminus16";
    keyMap = "pl";

    # Steady appearance.
    # Prevents visible switching halfway through boot.
    earlySetup = true;
  };

  # Login prompts.
  # Adjusts what greets me on each tty.
  services.getty = {
    # Automatic entry.
    # No greeter yet, and nobody else to hide from.
    autologinUser = vars.user.name;

    # Clean handover.
    # Leaves earlier messages visible.
    extraArgs = [ "--nonewline" "--noissue" "--noreset" "--noclear" ];
  };
}
