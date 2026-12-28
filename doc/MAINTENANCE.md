# Maintenance

Routine commands for updating the system and maintaining the Nix store.

## Contents

- [Automatic updates](#automatic-updates)
- [Flake updates](#flake-updates)
- [Garbage collection](#garbage-collection)
- [Rollback](#rollback)
- [Store optimization](#store-optimization)
- [Diagnostics](#diagnostics)

## Automatic updates

Dependabot opens pull requests for outdated inputs in `flake.lock` every Monday. Merge them after the `Checks` workflow passes.

Every Sunday at `06:00`, `system.autoUpgrade` in `sys/configuration.nix` builds `main` from GitHub and stages the next boot generation.

> [!WARNING]
> The staged generation comes from GitHub, not from `~/nix-configuration`. Push all local changes before Sunday to include them.

## Flake updates

Refresh all pinned inputs in `flake.lock`:

```bash
nix flake update --flake ~/nix-configuration
```

Update a single input instead:

```bash
nix flake update nixpkgs --flake ~/nix-configuration
```

Apply the configuration with the refreshed inputs:

```bash
sudo nixos-rebuild switch --flake ~/nix-configuration#nixos
```

Commit and push `flake.lock` afterwards. Otherwise, the next scheduled upgrade builds with the old inputs.

## Garbage collection

> [!CAUTION]
> Garbage collection removes unreferenced store paths and old generations. Deleted generations are no longer available for rollback.

A weekly collection is scheduled in `sys/modules/nix.nix` (via a systemd timer, retaining the last `14` days). To run one immediately:

```bash
sudo nix-collect-garbage --delete-older-than 14d
sudo nixos-rebuild boot --flake ~/nix-configuration#nixos
```

> [!IMPORTANT]
> Deleting generations leaves stale entries in the `systemd-boot` menu. `nixos-rebuild boot` (or `switch`) regenerates it.

> [!TIP]
> `sudo` only cleans root's profiles and the system profile. Run garbage collection without `sudo` to clean your user profiles:
>
> ```bash
> nix-collect-garbage --delete-older-than 14d
> ```

List the system generations:

```bash
sudo nix-env --list-generations --profile /nix/var/nix/profiles/system
```

Delete a specific generation, purge unreferenced paths, and refresh the boot menu:

```bash
sudo nix-env --delete-generations 7 --profile /nix/var/nix/profiles/system
sudo nix-collect-garbage
sudo nixos-rebuild boot --flake ~/nix-configuration#nixos
```

## Rollback

Revert to the previous generation:

```bash
sudo nixos-rebuild switch --rollback
```

> [!TIP]
> If the active generation fails to boot, hold `Space` during startup to open the `systemd-boot` menu, then select an older one.

## Store optimization

Deduplicate identical files in the store via hard links:

```bash
sudo nix-store --optimise
```

> [!TIP]
> Automatic deduplication of every future build is enabled in `sys/modules/nix.nix` through the `auto-optimise-store` setting.

Verify the store and repair corrupted paths:

```bash
sudo nix-store --verify --check-contents --repair
```

## Diagnostics

Check failed services and warnings from the current boot:

```bash
systemctl --failed
systemctl --user --failed
journalctl -b -p warning
```

Inspect the graphics driver, audio devices, and name resolution:

```bash
nvidia-smi
wpctl status
resolvectl status
```
