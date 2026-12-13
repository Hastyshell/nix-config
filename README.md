# nix-config

English | [简体中文](./README.zh-CN.md)

Personal Nix flake (`flake-parts`, 26.11) managing NixOS Wayland desktops, macOS hosts via `nix-darwin`, and standalone Home Manager Linux dev servers across `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`.

## Screenshots

![Wayland desktop with Niri and Waybar](assets/screenshot1.png)
![Niri overview](assets/screenshot2.png)

## Hosts

| Host | Platform | Arch | Role & Highlights |
| --- | --- | --- | --- |
| `hasty-desktop` | NixOS | `x86_64-linux` | Daily driver: NVIDIA, Lanzaboote secure boot, Niri, greetd, Waybar, Walker, Thunar, Sunshine |
| `vmware-desktop` | NixOS | `x86_64-linux` | VM desktop: Niri, greetd, Walker, Thunar, Sunshine (no NVIDIA, secure boot, or Waybar) |
| `hasty-homeserver` | nix-darwin | `aarch64-darwin` | Mac mini homeserver: matches `hasty-mba` plus OrbStack cask and login autostart ([guide](./hosts/darwin/README.md)) |
| `hasty-mba` | nix-darwin | `aarch64-darwin` | Personal MacBook: nix-darwin, Home Manager, nix-homebrew, macOS defaults ([guide](./hosts/darwin/README.md)) |
| `hasty-worker` | nix-darwin | `aarch64-darwin` | Work Mac: shared Darwin stack with work casks and Zed/Codex overrides ([guide](./hosts/darwin/README.md)) |
| `hasty-earningd` | Home Manager | `aarch64-linux` | Work Coder workspace (Rocky Linux 9), standalone CLI ([guide](./hosts/home/hasty-earningd/README.md)) |
| `hasty-dev-server` | Home Manager | `x86_64-linux` | Remote Linux dev server, standalone CLI |

## Stack

- **Shell & CLI**: Zsh (Oh My Zsh, autosuggestions, syntax highlighting), Starship (Tokyo Night), Zellij, Direnv, fzf, ripgrep, fd, jq/yq, btop, Nushell.
- **Editors**:
  - **Neovim** — pulls external config from [Hastyshell/diy.nvim](https://github.com/Hastyshell/diy.nvim) (`inputs.nvim-config`) with pre-wrapped LSP, formatter, and linter tooling (`nixd`, `lua-language-server`, `stylua`, `nixfmt`, `statix`, `deadnix`, `shellcheck`, `shfmt`, etc.).
  - **Zed** — desktop hosts; Vim mode with `diy.nvim`-aligned keybindings, Catppuccin Mocha, `nixd`/`rust-analyzer`/`clangd`, direnv integration, and Codex ACP.
- **AI & Coding Agents**: Claude Code, Codex, ChatGPT/Codex Desktop, T3 Code, and Antigravity CLI via `llm-agents.nix`.
- **Linux Desktop (Wayland)**: Niri (`niri-flake`), greetd (optional SDDM), Waybar, Walker, Alacritty, mako + avizo, swaylock (optional swayidle), kanshi, fcitx5, Thunar, Stylix, Sunshine, plus custom packages (`satty-shot`, `xwechat`, `assets`).
- **macOS Desktop**: nix-darwin, nix-homebrew (declarative brews/casks), macOS system defaults & Dock layout, iTerm2, Maccy, Stats, IntelliJ IDEA.

## Design Principles

- **Declarative and user-centric**: Keep shared configuration in Home Manager so the same shell, editor, and agent workflow travels across NixOS, macOS, and non-NixOS Linux.
- **Lean base, per-project dev shells**: Avoid preinstalling heavy language stacks globally; rely on per-project Nix dev shells activated by `direnv` (falling back to containers when needed).
- **Composable feature flags**: Toggle machine-specific capabilities (`niri`, `waybar`, `nvidia`, `lanzaboote`, `sunshine`, etc.) through [`options/default.nix`](./options/default.nix).
- **Keyboard-driven, calm Linux desktop**: Scrolling WM (Niri), terminal, and launcher first; minimal top-right bar and low-noise visual coherence.

## Repository Layout

```text
.
├── flake.nix          # Entrypoint: inputs, flake-parts wiring, formatter, devShell, packages.*
├── hosts/
│   ├── nixos/         # NixOS hosts (nixosConfigurations)
│   ├── darwin/        # macOS hosts (darwinConfigurations) + macOS deployment guide
│   └── home/          # Standalone Home Manager hosts (homeConfigurations)
├── modules/
│   ├── system/        # Shared, NixOS, and nix-darwin system modules
│   └── home/          # Shared CLI, cross-platform desktop, Linux desktop, and Darwin desktop modules
├── options/           # Custom feature flags (options/default.nix)
├── overlays/          # Nixpkgs overlays (llm-agents, mypkgs, package overrides)
└── pkgs/              # Custom derivations (internal pkgs.mypkgs.*, external packages.*)
```

## Usage

Run commands from the repository root.

### NixOS

Register machines in the `hosts` or `homes` list for their platform. Each host declares its identity, home directory and modules. For a headless NixOS host, omit the desktop modules from both `modules` and `homeModules` and leave desktop options unset.

Both desktops select greetd explicitly. To switch one to SDDM, set `nixos.desktop.displayManager = "sddm";` inside its `globalOptions.custom` block.

```bash
# First switch (before nh is installed)
sudo nixos-rebuild switch --flake .#hasty-desktop

# Daily switch / test with nh (-H is optional when matching current hostname)
nh os switch . -H hasty-desktop
nh os test . -H hasty-desktop
```

### macOS (`nix-darwin`)

```bash
# First deployment
sudo -E -H nix --extra-experimental-features "nix-command flakes" \
  run .#darwin-rebuild -- switch --flake .#hasty-mba

# Subsequent rebuilds
sudo darwin-rebuild switch --flake .#hasty-mba
```

See [`hosts/darwin/README.md`](./hosts/darwin/README.md) for `/etc` takeover, Homebrew app conflicts, proxy/prefetching, and verification commands.

### Standalone Home Manager

```bash
nix --extra-experimental-features "nix-command flakes" \
  run .#homeConfigurations.hasty-dev-server.activationPackage
```

See [`hosts/home/hasty-earningd/README.md`](./hosts/home/hasty-earningd/README.md) for `hasty-earningd`'s Coder storage persistence and restore flow.

### Format & Check

```bash
nix fmt
nix flake check --no-build
```

## CI & Binary Cache

GitHub Actions ([`.github/workflows/ci.yml`](./.github/workflows/ci.yml)) skips draft PRs and docs-only changes. On Nix changes it runs `nix fmt`, `nix flake check --no-build`, and NixOS dry-run evaluation; it builds custom packages when `pkgs/` or `flake.nix` changes, and runs full NixOS builds on `flake.lock` updates (or manual `workflow_dispatch`).

Both CI and system Nix configs ([`modules/system/common/nix.nix`](./modules/system/common/nix.nix), [`modules/system/darwin/common/nix.nix`](./modules/system/darwin/common/nix.nix)) include `https://cache.numtide.com` alongside `cache.nixos.org` and `nix-community.cachix.org` so large `llm-agents.nix` packages (such as `codex`) pull prebuilt binaries instead of compiling from source.

## Acknowledgements

- [ryan4yin/nix-config](https://github.com/ryan4yin/nix-config): many configurations were adapted from here.
- [niksingh710/ndots](https://github.com/niksingh710/ndots): inspired the flake layout.
- [vimjoyer](https://github.com/vimjoyer): YouTube videos taught many core Nix concepts.
- [nix-community/lanzaboote](https://github.com/nix-community/lanzaboote): solved secure boot alongside Windows in dual-boot.
- [hercules-ci/flake-parts](https://github.com/hercules-ci/flake-parts): structured the flake modularly.
- [sodiboo/niri-flake](https://github.com/sodiboo/niri-flake): made Niri configuration straightforward and reproducible.
- [basecamp/omarchy](https://github.com/basecamp/omarchy): inspired the Linux desktop aesthetic and two wallpapers.
