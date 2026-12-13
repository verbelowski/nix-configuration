{ dir }:
  # Directory validation.
  # Require the target path to exist.
  assert builtins.pathExists dir;
let
  # Directory entries.
  # Read what the target path contains.
  dirEntries = builtins.readDir dir;

  # File filtering.
  # Select regular entries with the Nix extension.
  isNixFile = name: builtins.match ".*\\.nix$" name != null;
  isRegularNixFile = name: dirEntries.${name} == "regular" && isNixFile name;
in
  # Module list.
  # Return absolute paths of the matching files.
  map (file: dir + "/${file}")
    (builtins.filter isRegularNixFile (builtins.attrNames dirEntries))
