# TODO

A list of planned changes and outstanding tasks for this configuration.

`[FINAL]` marks changes to apply once the configuration is complete.

## Boot

- [ ] `[FINAL]` Replace the hardware device identifiers in `hardware-configuration.nix`.
- [ ] `[FINAL]` Set `boot.loader.timeout` to `0` to skip the boot menu countdown.

## Desktop

- [ ] `[FINAL]` Remove `wayland.windowManager.niri.enableDefaultConfig` once the custom Niri configuration is complete.
- [ ] `[FINAL]` Update the `Keybindings` section in `README.md` to reflect the actual shortcuts used in the configuration.

## Gaming

- [ ] Configure Steam with GameMode support.

```nix
programs.steam = {
  package = pkgs.steam.override {
    extraPkgs = pkgs: with pkgs; [ gamemode ];
  };
};
```

## Documentation

- [ ] `[FINAL]` Once `boot.loader.timeout` is set to `0`, document in `MAINTENANCE.md` that the menu is opened by holding the `Space` key.

## Completed tasks

- [x] Add a `CLAUDE.md` file with project-specific instructions for Claude Code.
- [x] Add an Automatic updates section to `MAINTENANCE.md` and update the table of contents.
- [x] Add the user to the `gamemode` group.
- [x] Create a local backup of SSH keys in `bak/` and exclude the directory from Git.
- [x] Disable `hardware.nvidia.nvidiaSettings` to avoid installing an unnecessary X11 configuration tool.
- [x] Move static analysis tools (`statix`, `deadnix`, and `shellcheck`) into `devShells` in `flake.nix`.
- [x] Remove `networking.networkmanager.logLevel = "OFF"` and use the default `WARN` level.
- [x] Remove `security.sudo.wheelNeedsPassword = false` to require password authentication for `sudo`.
- [x] Remove `system.autoUpgrade.allowReboot` to use the default value of `false`.
- [x] Replace `documentation.enable = false` with `documentation.nixos.enable = false` to retain manual pages for all packages.
- [x] Replace `programs.zsh.syntaxHighlighting.enable = true` with `programs.zsh.fastSyntaxHighlighting.enable = true` for `26.11`.
- [x] Replace Hyprland with Niri.
  - [x] Review whether `environment.sessionVariables` and `home.sessionVariables` are still needed.
  - [x] Update `hardware.nix` and replace `hyprland.nix` with `niri.nix`.
  - [x] Update the `Project Structure`, `Keybindings`, and `References` sections in `README.md`.
  - [x] Update the project descriptions in `flake.nix` and `README.md`.
- [x] Set `nix.gc.dates` to `"Wed 03:00"` and `system.autoUpgrade.dates` to `"Sun 06:00"` to separate scheduled maintenance tasks.
- [x] Update `checks.yml` (Continuous Integration, CI) to use the development shell.
