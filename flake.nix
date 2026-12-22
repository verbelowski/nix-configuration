{
  # Flake description.
  # Summarize the project in its metadata.
  description = "Personal NixOS configuration with Niri and Noctalia shell dotfiles.";

  # Flake inputs.
  # Declare the external sources the configuration depends on.
  inputs = {
    # Nixpkgs release.
    # Follow the NixOS stable branch.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    # Home Manager release.
    # Match the corresponding NixOS version.
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # Flake outputs.
  # Produce the system configuration and development shell.
  outputs = { nixpkgs, home-manager, ... }: let
    # Shared variables.
    # Import common values from a separate file.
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
      # Load the system files and the Home Manager integration.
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
            # Share the system package set and install into the user profile.
            useGlobalPkgs = true;
            useUserPackages = true;

            # User arguments.
            # Forward shared values to Home Manager modules.
            extraSpecialArgs = sharedArgs;

            # File backups.
            # Rename conflicting paths with a suffix.
            backupFileExtension = "backup";

            # User environment.
            # Activate the home configuration.
            users.${vars.user.name} = import ./usr/home.nix;
          };
        }
      ];
    };

    # Development shells.
    # Offer environments for working on the repository.
    devShells = let
      # Package set.
      # Use x86_64 Linux builds.
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in {
      # Default shell.
      # Check code quality before committing.
      x86_64-linux.default = pkgs.mkShell {
        # Analysis tools.
        # Provide linters for Nix and shell scripts.
        packages = with pkgs; [
          statix
          deadnix
          shellcheck
        ];
      };
    };
  };
}
