<!-- Page layout. -->
<!-- Center the main content. -->
<div id="top" align="center">
  <!-- NixOS branding. -->
  <!-- Feature the official distribution logo. -->
  <img src=".github/assets/nixos-logo.png" alt="NixOS logo" width="100px" />

  <!-- Project identity. -->
  <!-- Display the repository name and description. -->
  <h3>nix-configuration</h3>
  <p>Personal NixOS configuration with Niri and Noctalia shell dotfiles.</p>

  <!-- Color scheme. -->
  <!-- Illustrate the desktop appearance. -->
  <img src=".github/assets/nixos-palette.png" alt="NixOS color palette" width="600px" />

  <!-- Layout spacing. -->
  <!-- Separate the header from the links. -->
  <br />

  <!-- Repository badges. -->
  <!-- Link each graphic to its corresponding page. -->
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
| `usr/` | Home Manager modules | `home.nix`                                        |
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
│   │   │   # NixOS branding.
│   │   │   # Feature the official distribution logo.
│   │   └── nixos-palette.png
│   │       # Color scheme.
│   │       # Illustrate the desktop appearance.
│   ├── workflows
│   │   └── checks.yml
│   │       # Automated checks.
│   │       # Verify configuration and code quality.
│   └── dependabot.yml
│       # Dependency updates.
│       # Monitor GitHub Actions and flake inputs for new versions.
├── doc
│   ├── CONTRIBUTING.md
│   │   # Commenting guidelines.
│   │   # Establish the comment style.
│   ├── INSTALLATION.md
│   │   # Installation guide.
│   │   # Describe the steps for a fresh system.
│   └── MAINTENANCE.md
│       # Maintenance instructions.
│       # Outline routine upkeep tasks.
├── lib
│   ├── import-modules.nix
│   │   # Module discovery.
│   │   # Load Nix files in alphabetical order.
│   └── shared-variables.nix
│       # Shared values.
│       # Provide common data to multiple modules.
├── sys
│   ├── modules
│   │   ├── boot.nix
│   │   │   # Boot configuration.
│   │   │   # Configure the kernel and bootloader.
│   │   ├── console.nix
│   │   │   # Terminal preferences.
│   │   │   # Customize the virtual console and autologin.
│   │   ├── hardware.nix
│   │   │   # Hardware and desktop.
│   │   │   # Enable drivers, key remapping, the compositor, and gaming tools.
│   │   ├── i18n.nix
│   │   │   # Regional settings.
│   │   │   # Set language, locale, and time zone.
│   │   ├── networking.nix
│   │   │   # Network services.
│   │   │   # Manage connections and encrypted domain name resolution.
│   │   ├── nix.nix
│   │   │   # Package management.
│   │   │   # Control package builds and store cleanup.
│   │   ├── security.nix
│   │   │   # System hardening.
│   │   │   # Restrict access and enable protections.
│   │   ├── systemd.nix
│   │   │   # Init system.
│   │   │   # Govern out-of-memory handling and logging.
│   │   └── users.nix
│   │       # User accounts.
│   │       # Assign shells and group memberships.
│   ├── configuration.nix
│   │   # System definition.
│   │   # Declare packages, variables, and automatic upgrades.
│   └── hardware-configuration.nix
│       # Hardware detection.
│       # Specify filesystem mounts and device settings.
├── usr
│   ├── modules
│   │   ├── git.nix
│   │   │   # Version control.
│   │   │   # Track changes and sign commits.
│   │   ├── neovim.nix
│   │   │   # Text editor.
│   │   │   # Personalize editor options and command aliases.
│   │   ├── niri.nix
│   │   │   # Window layout.
│   │   │   # Activate the compositor with default bindings.
│   │   ├── ssh.nix
│   │   │   # Remote access.
│   │   │   # Authenticate connections with SSH keys.
│   │   └── zsh.nix
│   │       # Command shell.
│   │       # Enhance the interactive terminal experience.
│   └── home.nix
│       # User profile.
│       # Combine the Home Manager modules.
├── .editorconfig
│   # Editor rules.
│   # Standardize file formatting options.
├── .gitattributes
│   # Path attributes.
│   # Define how Git treats repository files.
├── .gitignore
│   # Excluded paths.
│   # Keep build outputs and backups out of version control.
├── CLAUDE.md
│   # Assistant instructions.
│   # Guide Claude Code through the repository.
├── flake.lock
│   # Dependency locking.
│   # Pin each input to its exact source revision.
├── flake.nix
│   # Flake definition.
│   # List inputs and system outputs.
├── install.sh
│   # Installation script.
│   # Automate the NixOS deployment steps.
├── LICENSE
│   # License terms.
│   # Grant permission to use and modify the code.
├── README.md
│   # Project documentation.
│   # Summarize the configuration and its usage.
└── TODO.md
    # Pending tasks.
    # Document upcoming changes and code snippets.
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
- **Super+D**: open the application launcher.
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
- Zsh: [Runtime Parameters](https://zsh.sourceforge.io/Doc/Release/Options.html)
- Git: [Configuration Variables](https://git-scm.com/docs/git-config)
- Neovim: [User Preferences](https://neovim.io/doc/user/options/)

<!-- Star count. -->
<!-- Report the project's popularity on GitHub. -->
[stars]: https://img.shields.io/github/stars/verbelowski/nix-configuration?color=fabd2f&labelColor=282828&style=for-the-badge&logo=starship&logoColor=fabd2f
[stars-href]: https://github.com/verbelowski/nix-configuration/stargazers

<!-- Repository size. -->
<!-- Present the space used by the project. -->
[repo-size]: https://img.shields.io/github/repo-size/verbelowski/nix-configuration?color=b16286&labelColor=282828&style=for-the-badge&logo=github&logoColor=b16286
[repo-size-href]: https://github.com/verbelowski/nix-configuration

<!-- Release channel. -->
<!-- Show the stable NixOS release. -->
[nixos]: https://img.shields.io/badge/nixos-stable-blue.svg?color=458588&labelColor=282828&style=for-the-badge&logo=nixos&logoColor=458588
[nixos-href]: https://nixos.org/

<!-- License information. -->
<!-- Point to the MIT license. -->
[license]: https://img.shields.io/static/v1.svg?colorA=282828&colorB=98971a&label=license&message=mit&style=for-the-badge&logo=opensourceinitiative&logoColor=98971a
[license-href]: https://github.com/verbelowski/nix-configuration/blob/main/LICENSE
