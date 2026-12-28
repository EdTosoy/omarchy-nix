# Omarchy Nix

A personal, Nix-managed configuration for [Omarchy](https://omarchy.org), focused on keyboard-driven workflows, productivity, and a reproducible development environment.

This repository manages my Omarchy user environment declaratively with **Nix flakes and Home Manager**.

## Overview

The goal is to keep my Linux environment minimal, consistent, and maintainable while retaining Omarchy's desktop experience.

### Desktop

- **Window manager:** Hyprland
- **Desktop environment:** Omarchy
- **Configuration:** Lua-based Hyprland configuration
- **Layout:** Dwindle
- **Appearance:** Minimal borders, zero gaps, square corners
- **Animations:** Subtle workspace transitions
- **Input:** Real Programmers Dvorak
- **Window navigation:** Sway-inspired HJKL keybindings

### Development environment

- **Shell:** Bash
- **Editor:** Neovim ([separate repository](https://github.com/EdTosoy/nvim))
- **Terminal multiplexer:** tmux
- **Browser:** Qutebrowser
- **Search and navigation:** ripgrep, fzf, zoxide
- **Configuration management:** Nix flakes + Home Manager

## Repository structure

```text
omarchy-nix/
├── .github/
│   └── workflows/
│       └── validate.yml
├── config/
│   ├── qutebrowser/
│   │   ├── config.py
│   │   ├── greasemonkey/
│   │   └── styles/
│   └── tmux/
│       └── tmux.conf
├── docs/
│   └── application-theme-integration.md
├── home/
│   ├── default.nix
│   ├── cursor.nix
│   ├── hyprland.nix
│   ├── hyprland/
│   ├── programs/
│   │   ├── aliases.nix
│   │   ├── neovim.nix
│   │   ├── packages.nix
│   │   ├── qutebrowser.nix
│   │   ├── shell.nix
│   │   └── tmux.nix
│   ├── xkb.nix
│   └── xkb/
├── nvim/                  # Neovim Git submodule
├── scripts/
│   └── tmux-sessionizer
├── flake.nix
└── flake.lock
```

## Application theme integration

Application color ownership and integration points are documented in [docs/application-theme-integration.md](docs/application-theme-integration.md). Omarchy supplies the active palette; Home Manager owns personal app configuration. Ghostty and tmux already consume the generated terminal palette, Neovim uses GitHub Dark Dimmed directly, and qutebrowser reads the active Omarchy palette when it starts.

## Installation

### Prerequisites

- A working Omarchy installation
- Nix with Flakes enabled
- Home Manager
- Git

### Clone the repository

```bash
git clone --recurse-submodules \
  https://github.com/EdTosoy/omarchy-nix.git \
  ~/projects/omarchy-nix

cd ~/projects/omarchy-nix
```

### Apply the configuration

```bash
home-manager switch --flake .#jie
```

The flake currently targets `x86_64-linux` and the Home Manager configuration is defined for the `jie` user.

> This is a personal configuration, not a universal installer. Review the username, home directory, and hard-coded paths before adapting it to another machine.

## Managing the configuration

The configuration is declarative. Most user-level settings and application configurations are managed through Home Manager.

From the repository:

```bash
# Apply configuration changes
nrs

# Inspect repository changes
gs

# Update flake inputs
nix flake update

# Apply updated dependencies
nrs

# Clean old Nix generations
nix-clean
```

Some commands above are aliases defined in this repository.

## Design principles

- **Nix-first:** Prefer declarative configuration over manual setup.
- **Minimalism:** Keep the desktop clean and distraction-free.
- **Keyboard-driven:** Minimize unnecessary mouse interaction.
- **Modularity:** Keep application and desktop configurations separated.
- **Reproducibility:** Track dependencies and configuration changes in Git.
- **Maintainability:** Prefer simple solutions over accumulating workarounds.

## Acknowledgements

- [Omarchy](https://omarchy.org) — the foundation of the desktop environment.
- [Nix](https://nixos.org/) — declarative package and configuration management.
- [Home Manager](https://github.com/nix-community/home-manager) — user environment management.
- [Hyprland](https://hypr.land/) — dynamic tiling Wayland compositor.

---

Personal Linux environment. Continuously evolving.
