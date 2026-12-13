# Host configuration

- Each `<platform>/<hostname>/default.nix` declares the machine's identity, home directory and module choices. Keep desktop modules and features opt-in, even when all current machines on a platform use them.
- Put reusable behavior in modules. Keep hardware, network and local application settings with the host.
- Keep `mkHost` and `mkHome` focused on wiring the selected modules into flake outputs. Register each record once in the platform's explicit `hosts` or `homes` list with a unique hostname.
- On NixOS and Darwin, `globalOptions` is imported by both the system and Home Manager. Only put settings understood by both there. Set the account's home once and let integrated Home Manager inherit it.

Use the [NixOS](./nixos/README.md), [macOS](./darwin/README.md) or [standalone Home Manager](./home/README.md) guide to evaluate the affected output before switching.
