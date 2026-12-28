# Claude Code guidelines

Instructions for Claude Code in this personal NixOS configuration. See [README.md](README.md) for project structure and usage.

## Language

- **Replies**: Polish.
- **Code, comments, and documentation**: US English.

## Comments

Follow @doc/CONTRIBUTING.md for every comment you add or change in Nix files and in code blocks in documentation. In `install.sh`, keep the detailed block style already used there, except inside the Nix heredoc, which follows `CONTRIBUTING.md`.

## Verification

- **Static analysis**: run the commands from the static analysis step in `.github/workflows/checks.yml`, with the same exclusions.
- **New files**: stage them with `git add` before checking, as flakes ignore untracked files.
- **Options**: check names and defaults in the sources listed in `doc/CONTRIBUTING.md`, not from memory, and flag anything unverified.

## Restrictions

Ask before doing any of the following:

- **Disk operations**: running or modifying them in `install.sh`.
- **System changes**: running `sudo`, `nixos-rebuild`, or `nix-collect-garbage`.
- **State version**: changing `stateVersion`.
- **Hardware profile**: editing `sys/hardware-configuration.nix`.
- **Dependencies**: running `nix flake update` or editing `flake.lock`.
- **Git history**: committing or pushing.

## Conventions

- **Module placement**: group options by topic, not by key prefix, e.g. `programs.zsh` in `users.nix`.
- **Module imports**: never add them by hand, as `lib/import-modules.nix` loads every module automatically.
- **Shared values**: read user and host names from `lib/shared-variables.nix` instead of hardcoding them.

## Keeping files in sync

- **`install.sh`**: mirror every change in `doc/INSTALLATION.md`, and do not expand the script beyond the steps it covers.
- **Username**: update it in `install.sh` and `doc/INSTALLATION.md` when `vars.user.name` changes.
- **Garbage collection**: update `doc/MAINTENANCE.md` when the schedule or retention in `sys/modules/nix.nix` changes.
- **Automatic updates**: keep the schedules in `doc/MAINTENANCE.md` aligned with `sys/configuration.nix` and `.github/dependabot.yml`.
- **README**: update the repository structure tree when adding or removing a file.

## Working style

- **Tone**: be direct and objective, and disagree when warranted.
- **Scope**: change only what was requested, and state whether an edit affects behavior or only comments.
