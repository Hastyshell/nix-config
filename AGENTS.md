# AGENTS.md

Personal flake-parts configuration for NixOS, nix-darwin and standalone Home Manager.
See [hosts/AGENTS.md](./hosts/AGENTS.md) for host registration and module selection.

## Repository Layout

```
flake.nix          # Entrypoint: inputs, perSystem config, formatter
hosts/
  nixos/           # NixOS host definitions (<hostname>/)
  darwin/          # nix-darwin host definitions (<hostname>/)
  home/            # Standalone Home Manager host definitions (<hostname>/)
modules/
  home/            # Home Manager modules
    common/        #   Cross-platform CLI/shell tools (included in homeModules.default)
    linux/         #   Linux-specific HM modules
      cli.nix      #     Optional user tools (homeModules.linux.cli)
      desktop/     #     Desktop environment (homeModules.linux.desktop)
    darwin/        #   macOS-specific HM modules
  system/          # NixOS / system modules
    common/        #   Shared by nixosModules.default and darwinModules.default
    darwin/        #   macOS-specific system modules
    nixos/         #   NixOS-specific modules
      common/      #     Base NixOS config (included in nixosModules.default)
      desktop/     #     Desktop system config (nixosModules.desktop)
options/           # Centralized custom option declarations (options/default.nix)
overlays/          # Nixpkgs overlays (llm-agents, mypkgs, package overrides)
pkgs/              # Custom package derivations (internal pkgs.mypkgs.*, flat flake packages.* outputs)
```

## Conventions

- Keep imports inside the current directory tree. Compose sibling modules at their common parent. Do not use `../` imports.
- Declare identities, home directories and module selections in each host record. Keep desktop features opt-in.
- If a module depends on companion files (TOML, CSS, scripts, templates, etc.), put it in its own directory with `default.nix` and colocate those files there.

## Skills

Load these on-demand skills when performing related tasks:

- **`nix-build`** — build, apply, test, lint commands
- **`nix-code-style`** — formatting, naming, expressions, error handling
- **`nix-commit-style`** — conventional commit rules and examples
- **`nix-new-module`** — adding a new feature-gated module
- **`nix-new-package`** — creating a custom package derivation
