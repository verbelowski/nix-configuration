{ lib }: {
  # Computer name.
  # Picks which flake output gets built too.
  hostname = "nixos";

  # Account details.
  # My real inbox stays private behind noreply.
  user = {
    name = "vertennn";
    email = "145216301+verbelowski@users.noreply.github.com";
  };

  # Initial release.
  # Stored data relies on it, unlike package versions.
  stateVersion = "26.11";

  # Name styling.
  # Capitalizes visible text.
  capitalize = str: with lib.strings;
    toUpper (substring 0 1 str) + substring 1 (stringLength str - 1) str;
}
