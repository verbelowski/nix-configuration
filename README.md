<!-- ... -->
<!-- ... -->
<div id="top" align="center">
  <!-- ... -->
  <!-- ... -->
  <img src=".github/assets/nixos-logo.png" alt="NixOS logo" width="100px" />

  <!-- ... -->
  <!-- ... -->
  <h3>nix-configuration</h3>
  <p>Personal NixOS configuration with Niri and Noctalia shell dotfiles.</p>

  <!-- ... -->
  <!-- ... -->
  <img src=".github/assets/nixos-palette.png" alt="NixOS color palette" width="600px" />

  <!-- ... -->
  <!-- ... -->
  <br />

  <!-- ... -->
  <!-- ... -->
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
│   │   │   # ...
│   │   │   # ...
│   │   └── nixos-palette.png
│   │       # ...
│   │       # ...
│   ├── workflows
│   │   └── checks.yml
│   │       # ...
│   │       # ...
│   └── dependabot.yml
│       # ...
│       # ...
├── doc
│   ├── CONTRIBUTING.md
│   │   # ...
│   │   # ...
│   ├── INSTALLATION.md
│   │   # ...
│   │   # ...
│   └── MAINTENANCE.md
│       # ...
│       # ...
├── lib
│   ├── import-modules.nix
│   │   # ...
│   │   # ...
│   └── shared-variables.nix
│       # ...
│       # ...
├── sys
│   ├── modules
│   │   ├── audio.nix
│   │   │   # ...
│   │   │   # ...
│   │   ├── bluetooth.nix
│   │   │   # ...
│   │   │   # ...
│   │   ├── boot.nix
│   │   │   # ...
│   │   │   # ...
│   │   ├── console.nix
│   │   │   # ...
│   │   │   # ...
│   │   ├── desktop.nix
│   │   │   # ...
│   │   │   # ...
│   │   ├── gaming.nix
│   │   │   # ...
│   │   │   # ...
│   │   ├── hardware.nix
│   │   │   # ...
│   │   │   # ...
│   │   ├── i18n.nix
│   │   │   # ...
│   │   │   # ...
│   │   ├── networking.nix
│   │   │   # ...
│   │   │   # ...
│   │   ├── nix.nix
│   │   │   # ...
│   │   │   # ...
│   │   ├── security.nix
│   │   │   # ...
│   │   │   # ...
│   │   ├── systemd.nix
│   │   │   # ...
│   │   │   # ...
│   │   └── users.nix
│   │       # ...
│   │       # ...
│   ├── configuration.nix
│   │   # ...
│   │   # ...
│   └── hardware-configuration.nix
│       # ...
│       # ...
├── usr
│   ├── modules
│   │   ├── git.nix
│   │   │   # ...
│   │   │   # ...
│   │   ├── neovim.nix
│   │   │   # ...
│   │   │   # ...
│   │   ├── niri.nix
│   │   │   # ...
│   │   │   # ...
│   │   ├── ssh.nix
│   │   │   # ...
│   │   │   # ...
│   │   └── zsh.nix
│   │       # ...
│   │       # ...
│   └── home-configuration.nix
│       # ...
│       # ...
├── .editorconfig
│   # ...
│   # ...
├── .gitattributes
│   # ...
│   # ...
├── .gitignore
│   # ...
│   # ...
├── CLAUDE.md
│   # ...
│   # ...
├── flake.lock
│   # ...
│   # ...
├── flake.nix
│   # ...
│   # ...
├── install.sh
│   # ...
│   # ...
├── LICENSE
│   # ...
│   # ...
├── README.md
│   # ...
│   # ...
└── TODO.md
    # ...
    # ...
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

- Nix: [File Reference](https://nix.dev/reference/nix-manual)
- NixOS: [Options Search](https://search.nixos.org/options?channel=26.11) | [Manual](https://nixos.org/manual/nixos/stable/)
- Home Manager: [NixOS Settings](https://home-manager.dev/manual/26.11/nixos-options.xhtml)
- Niri: [Compositor Wiki](https://niri-wm.github.io/niri/)
- Noctalia: [Shell Documentation](https://docs.noctalia.dev/)
- Zsh: [Shell Options](https://zsh.sourceforge.io/Doc/Release/Options.html)
- Git: [Configuration Variables](https://git-scm.com/docs/git-config)
- Neovim: [User Preferences](https://neovim.io/doc/user/options/)

<!-- ... -->
<!-- ... -->
[stars]: https://img.shields.io/github/stars/verbelowski/nix-configuration?color=fabd2f&labelColor=282828&style=for-the-badge&logo=starship&logoColor=fabd2f
[stars-href]: https://github.com/verbelowski/nix-configuration/stargazers

<!-- ... -->
<!-- ... -->
[repo-size]: https://img.shields.io/github/repo-size/verbelowski/nix-configuration?color=b16286&labelColor=282828&style=for-the-badge&logo=github&logoColor=b16286
[repo-size-href]: https://github.com/verbelowski/nix-configuration

<!-- ... -->
<!-- ... -->
[nixos]: https://img.shields.io/badge/nixos-stable-blue.svg?color=458588&labelColor=282828&style=for-the-badge&logo=nixos&logoColor=458588
[nixos-href]: https://nixos.org/

<!-- ... -->
<!-- ... -->
[license]: https://img.shields.io/static/v1.svg?colorA=282828&colorB=98971a&label=license&message=mit&style=for-the-badge&logo=opensourceinitiative&logoColor=98971a
[license-href]: https://github.com/verbelowski/nix-configuration/blob/main/LICENSE
