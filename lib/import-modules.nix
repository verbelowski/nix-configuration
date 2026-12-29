{ dir }:
  # Early sanity check.
  # Fails loudly on any mistyped folder.
  assert builtins.pathExists dir;
let
  # Directory listing.
  # Helps skip folders before importing.
  dirEntries = builtins.readDir dir;

  # Filtering rules.
  # Drops anything except real Nix files.
  isNixFile = name: builtins.match ".*\\.nix$" name != null;
  isRegularNixFile = name: dirEntries.${name} == "regular" && isNixFile name;
in
  # Final paths.
  # Turns names into something imports accept.
  map (file: dir + "/${file}")
    (builtins.filter isRegularNixFile (builtins.attrNames dirEntries))
