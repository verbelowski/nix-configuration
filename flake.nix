{
  # Flake description.
  # Summarize the project in its metadata.
  description = "Personal NixOS configuration with Hyprland and Noctalia shell dotfiles.";

  # Flake inputs.
  # Declare the external sources the configuration depends on.
  inputs = {
    # Package source.
    # Track the stable NixOS branch.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    # Home Manager source.
    # Select the matching release branch.
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # Flake outputs.
  # Produce the system configuration and development shell.
  outputs = inputs@{ self, nixpkgs, home-manager, ... }: let
    # Shared variables.
    # Import common values using the nixpkgs library.
    vars = import ./lib/shared-variables.nix {
      inherit (nixpkgs) lib;
    };

    # Argument set.
    # Group the variables passed to both module systems.
    sharedArgs = {
      inherit vars;
    };
  in {
    # Host definition.
    # Assemble the system named by the shared hostname.
    nixosConfigurations.${vars.hostname} = nixpkgs.lib.nixosSystem {
      # System arguments.
      # Pass the set to NixOS modules.
      specialArgs = sharedArgs;

      # Module list.
      # Load the system files and the Home Manager module.
      modules = [
        # System modules.
        # Include the main and hardware configurations.
        ./sys/configuration.nix
        ./sys/hardware-configuration.nix

        # Home Manager module.
        # Integrate per-user configuration into the system build.
        home-manager.nixosModules.home-manager {
          # Home Manager settings.
          # Customize how the user environment is applied.
          home-manager = {
            # Package handling.
            # Share the system nixpkgs and install into the user profile.
            useGlobalPkgs = true;
            useUserPackages = true;

            # User arguments.
            # Supply the set to Home Manager modules.
            extraSpecialArgs = sharedArgs;

            # File backups.
            # Rename conflicting files instead of aborting activation.
            backupFileExtension = "backup";

            # User environment.
            # Apply the home configuration to the main user.
            users.${vars.user.name} = import ./usr/home.nix;
          };
        }
      ];
    };

    # Development shells.
    # Offer environments for working on the repository.
    devShells = let
      # Package set.
      # Use the x86_64 Linux packages from nixpkgs.
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in {
      # Default shell.
      # Check code quality before committing.
      x86_64-linux.default = pkgs.mkShell {
        # Analysis tools.
        # Provide formatters and linters for Nix and shell scripts.
        packages = with pkgs; [
          nixfmt
          statix
          deadnix
          shellcheck
        ];
      };
    };
  };
}
