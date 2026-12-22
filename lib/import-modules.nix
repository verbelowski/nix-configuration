{ dir }:
  # Directory validation.
  # Require the target path to exist.
  assert builtins.pathExists dir;
let
  # Directory entries.
  # Read the contents of the target path.
  dirEntries = builtins.readDir dir;

  # Extension filtering.
  # Match files by their suffix.
  isNixFile = name: builtins.match ".*\\.nix$" name != null;
  isRegularNixFile = name: dirEntries.${name} == "regular" && isNixFile name;
in
  # Module list.
  # Return absolute paths of the matching files.
  map (file: dir + "/${file}")
    (builtins.filter isRegularNixFile (builtins.attrNames dirEntries))
