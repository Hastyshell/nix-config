# Add a standalone Home Manager environment

Use this for an existing Linux account outside NixOS. Run the commands from the repository root as that user.

1. Create `hosts/home/lab-dev/default.nix`. Use the actual `$HOME`, even when it lives on a mounted volume. Set `system` to `x86_64-linux` or `aarch64-linux` for the target machine.

```nix
{ self, ... }:
{
  hostname = "lab-dev";
  username = "dev";
  homeDirectory = "/mnt/data/dev";
  fullName = "Dev Example";
  email = "dev@example.org";
  system = "x86_64-linux";
  homeModules = [
    self.homeModules.default
    self.homeModules.linux.cli
  ];
}
```

2. Add `(import ./lab-dev { inherit self; })` to `homes` in [default.nix](./default.nix). The hostname becomes the key under `homeConfigurations`.
3. Track the files, then verify the resolved home directory and build the activation package.

```sh
git add hosts/home/lab-dev hosts/home/default.nix
nix eval --raw .#homeConfigurations.lab-dev.config.home.homeDirectory
nix build .#homeConfigurations.lab-dev.activationPackage
```

Run `./result/activate` on the target account when ready to apply the changes.

`self.homeModules.linux.cli` imports an optional module that adds six tools to `home.packages`. Omit that entry to skip them. For machine-specific settings, add `./home.nix` to the list or use an inline module as in [hasty-dev-server](./hasty-dev-server/default.nix). The [Coder workspace guide](./hasty-earningd/README.md) covers persistent storage and recovery.
