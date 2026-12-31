<!-- Centered banner. -->
<!-- Marks where readers can jump back. -->
<div id="top" align="center">
  <!-- Familiar snowflake. -->
  <!-- Identifies my distribution at once. -->
  <img src=".github/assets/nixos-logo.png" alt="NixOS logo" width="100px" />

  <!-- Project title. -->
  <!-- Keeps search results umambiguous. -->
  <h3>nix-configuration</h3>
  <p>Personal NixOS configuration with Niri and Noctalia shell dotfiles.</p>

  <!-- Color preview. -->
  <!-- Displays shades picked for my future desktop. -->
  <img src=".github/assets/nixos-palette.png" alt="NixOS color palette" width="600px" />

  <!-- Visual gap. -->
  <!-- Adds space before those colorful labels. -->
  <br />

  <!-- Status badges. -->
  <!-- Gives newcomers quick facts. -->
  [![GitHub stargazers count][stars]][stars-href]
  [![GitHub repository size][repo-size]][repo-size-href]
  [![NixOS stable release branch][nixos]][nixos-href]
  [![MIT open source license][license]][license-href]
</div>

> [!WARNING]
> **Work in progress.** This is a personal configuration for my own machine, not a tutorial or a general-purpose installer. It is incomplete and changes continuously, so deploying it will not yet provide a fully working graphical environment. Browse and reuse ideas at your own risk.

## Contents

- [Overview](#overview)
- [Target hardware](#target-hardware)
- [Repository structure](#repository-structure)
- [Usage](#usage)
- [Keybindings](#keybindings)
- [Documentation](#documentation)
- [License](#license)
- [References](#references)

## Overview

A flake-based NixOS configuration for a single desktop machine, managed through `flake.nix`.

| Path   | Role                 | Key files                                         |
| ------ | -------------------- | ------------------------------------------------- |
| `sys/` | NixOS modules        | `configuration.nix`, `hardware-configuration.nix` |
| `usr/` | Home Manager modules | `home-configuration.nix`                          |
| `lib/` | Shared helpers       | `import-modules.nix`, `shared-variables.nix`      |

To add a module, create a `.nix` file in `sys/modules/` or `usr/modules/`. The `import-modules.nix` helper loads regular `.nix` files alphabetically, without subdirectories or manual imports. Stage new files with `git add` because flakes ignore untracked files.

## Target hardware

This configuration targets a Lenovo IdeaCentre Gaming 5 desktop:

- **CPU**: Intel Core i5-10400F (6 cores, 12 threads, 2.90–4.30 GHz, 12 MB cache)
- **Chipset**: Intel B560
- **RAM**: 16 GB DDR4 (3200 MHz)
- **GPU**: NVIDIA GeForce RTX 3060 (12 GB GDDR6)
- **Storage**: 512 GB NVMe SSD, 120 GB SATA SSD, 1 TB USB SSD, 2 TB USB HDD
- **Network**: Wi-Fi 5 (802.11 a/b/g/n/ac), 10/100/1000 Mbps Ethernet
- **PSU**: 380 W

## Repository structure

```bash
├── .github
│   ├── assets
│   │   ├── nixos-logo.png
│   │   │   # Header icon.
│   │   │   # Official NixOS emblem displayed above my title.
│   │   └── nixos-palette.png
│   │       # Color samples.
│   │       # Taken straight from my desktop's scheme.
│   ├── workflows
│   │   └── checks.yml
│   │       # Automated checking.
│   │       # Broken code gets caught before it reaches any machine.
│   └── dependabot.yml
│       # Update bot.
│       # Proposes newer dependency versions on a timer.
├── doc
│   ├── CONTRIBUTING.md
│   │   # Comment rules.
│   │   # How I want explanations written across this repo.
│   ├── INSTALLATION.md
│   │   # Fresh install.
│   │   # Helps whenever my script fails.
│   └── MAINTENANCE.md
│       # Upkeep notes.
│       # Commands I would otherwise forget between cleanups.
├── lib
│   ├── import-modules.nix
│   │   # Helper code.
│   │   # Both halves rely on this, so neither owns it.
│   └── shared-variables.nix
│       # Common values.
│       # Defines each name once for reuse.
├── sys
│   ├── modules
│   │   ├── audio.nix
│   │   │   # Audio support.
│   │   │   # Lets older programs use PipeWire.
│   │   ├── bluetooth.nix
│   │   │   # Wireless gadgets.
│   │   │   # Pairs devices without any cables.
│   │   ├── boot.nix
│   │   │   # Startup chain.
│   │   │   # Brings this machine up after power on.
│   │   ├── console.nix
│   │   │   # Plain consoles.
│   │   │   # Shows Polish letters before graphics load.
│   │   ├── desktop.nix
│   │   │   # Compositor session.
│   │   │   # Draws windows on this machine.
│   │   ├── gaming.nix
│   │   │   # Play extras.
│   │   │   # Boosts speed while a title is running.
│   │   ├── hardware.nix
│   │   │   # Physical components.
│   │   │   # Handles whatever sits inside this case.
│   │   ├── i18n.nix
│   │   │   # Regional formats.
│   │   │   # Mixes English text with Polish conventions.
│   │   ├── networking.nix
│   │   │   # Online access.
│   │   │   # Gets me connected with some privacy.
│   │   ├── nix.nix
│   │   │   # Package manager.
│   │   │   # Decides how software gets built.
│   │   ├── security.nix
│   │   │   # Safety limits.
│   │   │   # Restricts powerful actions.
│   │   ├── systemd.nix
│   │   │   # Background services.
│   │   │   # Keeps unattended work healthy.
│   │   └── users.nix
│   │       # Login account.
│   │       # Describes who I am on this system.
│   ├── configuration.nix
│   │   # Root module.
│   │   # Gathers everything from that folder.
│   └── hardware-configuration.nix
│       # Machine specifics.
│       # Records hardware NixOS detected on this computer.
├── usr
│   ├── modules
│   │   ├── git.nix
│   │   │   # Version control.
│   │   │   # Sets how I track my changes.
│   │   ├── kitty.nix
│   │   │   # Terminal emulator.
│   │   │   # Hosts my command line sessions.
│   │   ├── neovim.nix
│   │   │   # Vim replacement.
│   │   │   # Makes quick work comfortable.
│   │   ├── niri.nix
│   │   │   # Window layout.
│   │   │   # Shapes how my desktop looks on screen.
│   │   ├── ssh.nix
│   │   │   # Key handling.
│   │   │   # Secures access to my online code.
│   │   └── zsh.nix
│   │       # Interactive shell.
│   │       # Makes everyday terminal work easier.
│   └── home-configuration.nix
│       # Home entry.
│       # Collects settings without their own module.
├── .editorconfig
│   # Formatting rules.
│   # Any editor picks up the same indentation from here.
├── .gitattributes
│   # Line endings.
│   # Stops Windows carriage returns from breaking scripts.
├── .gitignore
│   # Ignored paths.
│   # Keeps local clutter from being committed.
├── CLAUDE.md
│   # Assistant instructions.
│   # Sets ground rules for AI in this repo.
├── flake.lock
│   # Pinned revisions.
│   # Locks exact commits for identical rebuilds.
├── flake.nix
│   # Main entrypoint.
│   # Any build starts by reading this.
├── install.sh
│   # Bootstrap script.
│   # Less typing on a blank computer.
├── LICENSE
│   # Usage terms.
│   # MIT lets others borrow pieces freely.
├── README.md
│   # Front page.
│   # What people see first what they open my repo.
└── TODO.md
    # Open tasks.
    # Work left before I call this finished.
```

## Usage

Apply the configuration after making changes:

```bash
sudo nixos-rebuild switch --flake ~/nix-configuration#nixos
```

For a clean installation, follow [INSTALLATION.md](doc/INSTALLATION.md). For routine upkeep, see [MAINTENANCE.md](doc/MAINTENANCE.md).

## Keybindings

Only bindings relevant to working on this configuration are listed here.

Niri:

- **Super+T**: open a terminal.
- **Super+Q**: close the focused window.
- **Super+Shift+E**: exit the session.
- **Ctrl+Alt+F1-F6**: switch between virtual consoles.

Neovim:

- **`:%d`**: delete the entire buffer content.
- **`"+y`**: copy the selection to the system clipboard.
- **`"+p`**: paste from the system clipboard.
- **`:e file.nix`**: open a file.

## Documentation

- [INSTALLATION.md](doc/INSTALLATION.md): fresh system installation.
- [MAINTENANCE.md](doc/MAINTENANCE.md): updates, garbage collection, rollbacks, and store optimization.
- [CONTRIBUTING.md](doc/CONTRIBUTING.md): comment style for the Nix files and documentation.

## License

Distributed under the terms of the MIT License. See [LICENSE](LICENSE).

## References

- NixOS: [nixos.org](https://nixos.org/manual/nixos/stable/) | [search.nixos.org](https://search.nixos.org/options?channel=26.11)
- Nix Package Manager: [nix.dev](https://nix.dev/reference/nix-manual)
- Home Manager: [home-manager.dev](https://home-manager.dev/manual/26.11/nixos-options.xhtml)
- Niri: [niri-wm.github.io](https://niri-wm.github.io/niri/)
- Noctalia: [docs.noctalia.dev](https://docs.noctalia.dev/)
- Kitty: [sw.kovidgoyal.net](https://sw.kovidgoyal.net/kitty/conf/)
- Zsh: [zsh.sourceforge.io](https://zsh.sourceforge.io/Doc/Release/Options.html)
- Git: [git-scm.com](https://git-scm.com/docs/git-config)
- Neovim: [neovim.io](https://neovim.io/doc/user/options/)

<!-- Stargazer count. -->
<!-- Links to whoever bookmarked this project. -->
[stars]: https://img.shields.io/github/stars/verbelowski/nix-configuration?color=fabd2f&labelColor=282828&style=for-the-badge&logo=starship&logoColor=fabd2f
[stars-href]: https://github.com/verbelowski/nix-configuration/stargazers

<!-- Download size. -->
<!-- How light a clone will be. -->
[repo-size]: https://img.shields.io/github/repo-size/verbelowski/nix-configuration?color=b16286&labelColor=282828&style=for-the-badge&logo=github&logoColor=b16286
[repo-size-href]: https://github.com/verbelowski/nix-configuration

<!-- Release channel. -->
<!-- Shows I picked stable over unstable. -->
[nixos]: https://img.shields.io/badge/nixos-stable-blue.svg?color=458588&labelColor=282828&style=for-the-badge&logo=nixos&logoColor=458588
[nixos-href]: https://nixos.org/

<!-- License tag. -->
<!-- Opens full legal wording. -->
[license]: https://img.shields.io/static/v1.svg?colorA=282828&colorB=98971a&label=license&message=mit&style=for-the-badge&logo=opensourceinitiative&logoColor=98971a
[license-href]: https://github.com/verbelowski/nix-configuration/blob/main/LICENSE
