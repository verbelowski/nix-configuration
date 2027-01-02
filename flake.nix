{
  # Brief summary.
  # Appears whenever someone inspects flake metadata.
  description = "Personal NixOS configuration with Niri and Noctalia shell dotfiles.";

  # External sources.
  # Downloads for this build are declared here.
  inputs = {
    # Stable branch.
    # I prefer fewer breakages over newest packages.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    # Dotfile tooling.
    # Follows NixOS releases to keep options compatible.
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # Build results.
  # What the sources above get turned into.
  outputs = { nixpkgs, home-manager, ... }: let
    # Global names.
    # Loads early, because later values depend on it.
    vars = import ./lib/shared-variables.nix {
      inherit (nixpkgs) lib;
    };

    # Argument bundle.
    # Spares modules from repeating that import.
    sharedArgs = {
      inherit vars;
    };
  in {
    # This machine.
    # Allows rebuild commands to find it by name.
    nixosConfigurations.${vars.hostname} = nixpkgs.lib.nixosSystem {
      # Early delivery.
      # Provides values even while imports get resolved.
      specialArgs = sharedArgs;

      # Module list.
      # Order hardly matters, since options merge.
      modules = [
        # Core files.
        # Keeps hardware apart, safe to regenerate anytime.
        ./sys/configuration.nix
        ./sys/hardware-configuration.nix

        # Integrated dotfiles.
        # Updates both sides with one rebuild.
        home-manager.nixosModules.home-manager {
          # Shared options.
          # How both module systems cooperate.
          home-manager = {
            # Single nixpkgs.
            # Reuses one copy to save evaluation time.
            useGlobalPkgs = true;
            useUserPackages = true;

            # Forwarded values.
            # User modules receive identical names to NixOS ones.
            extraSpecialArgs = sharedArgs;

            # Collision safety.
            # Old copies get renamed, preventing failed activation.
            backupFileExtension = "backup";

            # My profile.
            # Links this entry to its account.
            users.${vars.user.name} = import ./usr/home-configuration.nix;
          };
        }
      ];
    };

    # Local tooling.
    # Gives me checks identical to CI.
    devShells = let
      # Prebuilt set.
      # Good enough here, as linters require no unfree license.
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in {
      # Fallback environment.
      # Opens when I run a bare nix develop.
      x86_64-linux.default = pkgs.mkShell {
        # Code linters.
        # Flags sloppy work early.
        packages = with pkgs; [
          statix
          deadnix
          shellcheck
        ];
      };
    };
  };
}
