{ lib }: {
  # Machine identity.
  # Set the system hostname.
  hostname = "nixos";

  # Account profile.
  # Define the primary user's name and email.
  user = {
    name = "vertennn";
    email = "145216301+verbelowski@users.noreply.github.com";
  };

  # State compatibility.
  # Preserve the NixOS release of the first installation.
  stateVersion = "26.11";

  # Text transformation.
  # Convert the first character to uppercase.
  capitalize = str: with lib.strings;
    toUpper (substring 0 1 str) + substring 1 (stringLength str - 1) str;
}
