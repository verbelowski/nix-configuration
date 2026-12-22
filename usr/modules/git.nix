{ lib, pkgs, vars, ... }: let
  # Signing wrapper.
  # Load the private key into the agent when required.
  signWrapper = pkgs.writeShellApplication {
    # Executable name.
    # Identify the generated shell command.
    name = "git-ssh-sign";

    # Runtime dependencies.
    # Make OpenSSH commands available to the script.
    runtimeInputs = [ pkgs.openssh ];

    # Script contents.
    # Authenticate with the agent before signing.
    text = ''
      # Signing key.
      # Point to the SSH identity file.
      key="$HOME/.ssh/id_ed25519_sign"

      # Operation filter.
      # Run only when creating signatures.
      if [ "''${2:-}" = sign ]; then
        ssh-add -T "$key.pub" 2>/dev/null || ssh-add "$key" </dev/tty
      fi

      # Command handoff.
      # Replace this process with ssh-keygen and pass Git's arguments.
      exec ssh-keygen "$@"
    '';
  };
in {
  # Git configuration.
  # Set version control settings.
  programs.git = {
    # Program activation.
    # Enable Git versioning.
    enable = true;

    # Global defaults.
    # Share these settings across repositories.
    settings = {
      # User identity.
      # Record the author and committer information.
      user = {
        # Account details.
        # Provide the display name and email address.
        name = vars.capitalize vars.user.name;
        email = vars.user.email;

        # SSH signing.
        # Use this public key for commit and tag signatures.
        signingKey = "~/.ssh/id_ed25519_sign.pub";
      };

      # Cryptography backend.
      # Prefer OpenSSH over GPG.
      gpg = {
        # Key format.
        # Select the SSH method for commit and tag signatures.
        format = "ssh";

        # SSH integration.
        # Declare the allowed keys and the helper command.
        ssh = {
          # Signer verification.
          # Reference the list of trusted public keys.
          allowedSignersFile = "~/.ssh/allowed_signers";

          # Signing command.
          # Add the identity to the SSH agent when needed.
          program = lib.getExe signWrapper;
        };
      };

      # Verified history.
      # Sign new commits and annotated tags by default.
      commit.gpgSign = true;
      tag.gpgSign = true;

      # Line endings.
      # Convert CRLF to LF when staging files.
      core.autocrlf = "input";

      # Initial branch.
      # Start new repositories on main.
      init.defaultBranch = "main";

      # GitHub transport.
      # Rewrite HTTPS URLs to use SSH.
      url."git@github.com:".insteadOf = "https://github.com/";

      # Fetch cleanup.
      # Delete remote-tracking references to branches removed upstream.
      fetch.prune = true;

      # Pull strategy.
      # Rebase local commits onto fetched changes.
      pull.rebase = true;

      # Publishing defaults.
      # Control what is pushed and how upstreams are created.
      push = {
        # Upstream tracking.
        # Link new branches to their remote on the first push.
        autoSetupRemote = true;

        # Tag publishing.
        # Include annotated versions reachable from the pushed commits.
        followTags = true;
      };

      # History rewriting.
      # Manage local changes and branch pointers during rebases.
      rebase = {
        # Working tree preservation.
        # Stash uncommitted changes before rebasing.
        autoStash = true;

        # Rebase cleanup.
        # Arrange fixup and squash commits automatically.
        autoSquash = true;

        # Reference updates.
        # Move branches that point to commits being rebased.
        updateRefs = true;
      };

      # Merge display.
      # Show the common ancestor in conflict markers.
      merge.conflictStyle = "zdiff3";

      # Change comparison.
      # Define how Git detects and displays changes.
      diff = {
        algorithm = "histogram";
        colorMoved = "default";
      };

      # Previous resolutions.
      # Reuse saved solutions for recurring conflicts.
      rerere.enabled = true;
    };
  };
}
