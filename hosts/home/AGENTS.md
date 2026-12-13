# Standalone Home Manager

- Register Linux user environments in `homes` in [default.nix](./default.nix). The hostname is the key under `homeConfigurations`.
- Require `username`, `homeDirectory`, `fullName`, `email`, `system` and `homeModules` in each record. Use the account's actual absolute home path, including nonstandard mounts.
- Select reusable Home Manager modules in `homeModules`. Put host-specific shell setup and companion scripts in the host directory. Keep machine-wide settings in the OS configuration.
- Evaluate the activation package as described in [README.md](./README.md). For changes to the Coder workspace, check [its storage and restore instructions](./hasty-earningd/README.md) first.
