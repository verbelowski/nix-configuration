{ vars, ... }: {
  # Terminal settings.
  # Customize the virtual console.
  console = {
    # Display and input.
    # Set the font and keyboard layout.
    font = "Lat2-Terminus16";
    keyMap = "pl";

    # Early setup.
    # Apply the font and keymap in the initial ramdisk.
    earlySetup = true;
  };

  # Getty service.
  # Configure the text login on virtual consoles.
  services.getty = {
    # Automatic login.
    # Sign in the main user without a prompt.
    autologinUser = vars.user.name;

    # Console output.
    # Suppress the issue banner and screen clearing.
    extraArgs = [ "--nonewline" "--noissue" "--noreset" "--noclear" ];
  };
}
