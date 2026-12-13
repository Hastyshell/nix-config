# Add a NixOS machine

Run commands from the repository root. This example adds a headless machine named `lab-node` with an integrated Home Manager user.

1. Create `hosts/nixos/lab-node/`. Use the target machine's `hardware-configuration.nix`, including its filesystems and `nixpkgs.hostPlatform`. Import it in `configuration.nix` and configure the bootloader, network, time zone and `users.users.dev` for that machine.
2. Create `home.nix` for user-specific settings. An empty module is `{ }`.
3. Save the following record as `lab-node/default.nix`. Replace the sample identity and match `username` to the system account.

```nix
{ self, ... }:
{
  hostname = "lab-node";
  username = "dev";
  homeDirectory = "/home/dev";
  fullName = "Dev Example";
  email = "dev@example.org";
  modules = [
    self.customOptions
    ./configuration.nix
    self.nixosModules.default
  ];
  homeModules = [
    self.customOptions
    ./home.nix
    self.homeModules.default
  ];
  globalOptions = { };
}
```

4. Add `(import ./lab-node { inherit self; })` to `hosts` in [default.nix](./default.nix). Make the new files visible to the Git flake and evaluate the system.

```sh
git add hosts/nixos/lab-node hosts/nixos/default.nix
nix eval --raw .#nixosConfigurations.lab-node.config.system.build.toplevel.drvPath
```

For a desktop, follow [vmware-desktop](./vmware-desktop/default.nix) for both module lists and `globalOptions.custom`. Choose the display manager explicitly. [hasty-desktop](./hasty-desktop/default.nix) also enables Waybar, NVIDIA and Lanzaboote.

On the target machine, test with `sudo nixos-rebuild test --flake .#lab-node`. Use `switch` in place of `test` to make it the boot default.
