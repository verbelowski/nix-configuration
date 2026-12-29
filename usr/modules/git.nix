{ lib, pkgs, vars, ... }: let
  # Signing helper.
  # Unlocks once per session, not every commit.
  signWrapper = pkgs.writeShellApplication {
    # Script label.
    # What error messages will show.
    name = "git-ssh-sign";

    # Needed binaries.
    # Pins exact versions, whatever PATH holds.
    runtimeInputs = [ pkgs.openssh ];

    # Script body.
    # Git runs this where ssh-keygen would normally go.
    text = ''
      # Dedicated key.
      # Limits damage whenever something leaks.
      key="$HOME/.ssh/id_ed25519_sign"

      # Delayed unlocking.
      # Prompts on my terminal, even with piped input.
      if [ "''${2:-}" = sign ]; then
        ssh-add -T "$key.pub" 2>/dev/null || ssh-add "$key" </dev/tty
      fi

      # Final handover.
      # Every argument goes through untouched.
      exec ssh-keygen "$@"
    '';
  };
in {
  # Version control.
  # Defaults I would otherwise set by hand everywhere.
  programs.git = {
    # Master switch.
    # Without this, nothing below gets written to disk.
    enable = true;

    # Config keys.
    # Names follow Git's own manual, so lookups are direct.
    settings = {
      # Author identity.
      # Records who made each change.
      user = {
        # Real handle.
        # Pairs my capitalized name with private email.
        name = vars.capitalize vars.user.name;
        email = vars.user.email;

        # Public half.
        # Tells Git which key signs my work.
        signingKey = "~/.ssh/id_ed25519_sign.pub";
      };

      # Signature options.
      # GitHub marks verified commits with a badge.
      gpg = {
        # Key type.
        # Much less hassle than managing GPG keyrings.
        format = "ssh";

        # Verification details.
        # Matters whenever signatures are involved.
        ssh = {
          # Trusted people.
          # Lets git log validate signatures.
          allowedSignersFile = "~/.ssh/allowed_signers";

          # Own wrapper.
          # Routes signing through my helper above.
          program = lib.getExe signWrapper;
        };
      };

      # Mandatory signatures.
      # Protects history when I forget to sign.
      commit.gpgSign = true;
      tag.gpgSign = true;

      # Line endings.
      # Stripe Windows carriage returns from commits.
      core.autocrlf = "input";

      # Branch naming.
      # Matches new GitHub repositories.
      init.defaultBranch = "main";

      # SSh rewriting.
      # Pasted web links still authenticate with my key.
      url."git@github.com:".insteadOf = "https://github.com/";

      # Stale refs.
      # Branches deleted remotely disappear here too.
      fetch.prune = true;

      # Linear history.
      # Avoids pointless merge commits while syncing.
      pull.rebase = true;

      # Easier publishing.
      # Less typing when sharing work.
      push = {
        # New branches.
        # Smooths each first push without upstream errors.
        autoSetupRemote = true;

        # Version markers.
        # Annotated ones travel along with their commits.
        followTags = true;
      };

      # Rewriting history.
      # Eases cleaning up before review.
      rebase = {
        # Dirty tree.
        # Uncommitted edits survive the operation.
        autoStash = true;

        # Fixup commits.
        # Moves amendments into places automatically.
        autoSquash = true;

        # Stacked branches.
        # Keeps intermediate pointers in step.
        updateRefs = true;
      };

      # Better conflicts.
      # Shows the common ancestor for context.
      merge.conflictStyle = "zdiff3";

      # Readable patches.
      # Better matching, with moved blocks colored differently.
      diff = {
        algorithm = "histogram";
        colorMoved = "default";
      };

      # Remembered fixes.
      # Solves repeated conflicts for me.
      rerere.enabled = true;
    };
  };
}
