# macOS Hosts (`darwinConfigurations`)

This directory defines macOS hosts managed with `nix-darwin`, Home Manager, and `nix-homebrew`:

- `hasty-homeserver`: Mac mini homeserver (`aarch64-darwin`)
- `hasty-mba`: personal MacBook Air (`aarch64-darwin`)
- `hasty-worker`: work Mac (`aarch64-darwin`)

All commands below assume you are at the repository root. Replace `hasty-mba` with `hasty-homeserver` or `hasty-worker` when targeting another macOS machine.

## Add a Mac

1. Create `hosts/darwin/lab-mac/` using [hasty-mba](./hasty-mba/default.nix) as a starting point. Set `hostname = "lab-mac";`, the existing macOS account's `username` and `homeDirectory`, and the Git `fullName` and `email`. This flake targets Apple Silicon (`aarch64-darwin`).
2. Configure the time zone and machine-specific Homebrew casks in `configuration.nix`. Put personal app settings in `home.nix`, or use `{ }` if there are none. Review the selected `modules` and `homeModules`. Leave `globalOptions = { };` unless a setting belongs to both.
3. Add `(import ./lab-mac { inherit self; })` to `hosts` in [default.nix](./default.nix). Track the new files and evaluate the system.

```sh
git add hosts/darwin/lab-mac hosts/darwin/default.nix
nix eval --raw .#darwinConfigurations.lab-mac.system.drvPath
```

Use `lab-mac` in the deployment commands below. Review your installed casks before switching because Homebrew activation uninstalls unmanaged entries.

## First Deployment

Use this repository's `.#darwin-rebuild` output (do not run `sudo nix run github:nix-darwin/...` directly):

```bash
sudo -E -H nix --option connect-timeout 60 --option download-attempts 10 \
  --extra-experimental-features "nix-command flakes" \
  run .#darwin-rebuild -- switch --flake .#hasty-mba
```

## Daily Rebuild

After the first successful activation:

```bash
sudo darwin-rebuild switch --flake .#hasty-mba
```

If `darwin-rebuild` is not yet on `PATH`, re-run the first deployment command.

> If shell integration, fonts, or macOS defaults do not take effect immediately, restart the terminal, log out and back in, or reboot.

## Verification

```bash
nix --extra-experimental-features "nix-command flakes" \
  eval .#darwinConfigurations.hasty-mba.config.networking.hostName

nix --extra-experimental-features "nix-command flakes" \
  eval .#darwinConfigurations.hasty-mba.config.homebrew.casks --json

nix --extra-experimental-features "nix-command flakes" \
  eval .#darwinConfigurations.hasty-mba.config.fonts.packages --apply builtins.length
```

## Troubleshooting

### First `/etc` takeover

If activation reports unexpected `/etc/bashrc` or `/etc/zshrc` files, back them up and re-run:

```bash
sudo mv /etc/zshrc /etc/zshrc.before-nix-darwin
sudo mv /etc/bashrc /etc/bashrc.before-nix-darwin
```

### Existing `/Applications/*.app` conflicts

If Homebrew reports that a cask's app already exists under `/Applications`, move it aside and re-run:

```bash
mv "/Applications/AppName.app" "$HOME/Desktop/AppName.app.before-nix"
```

### Network timeouts or `early EOF`

Export proxy variables in your current shell before running `sudo -E` (avoid `sudo launchctl setenv`, which SIP may block):

```bash
export http_proxy=http://127.0.0.1:7890
export https_proxy=http://127.0.0.1:7890
export all_proxy=socks5://127.0.0.1:7890
export HTTP_PROXY=$http_proxy
export HTTPS_PROXY=$https_proxy
export ALL_PROXY=$all_proxy
export GIT_HTTP_VERSION=HTTP/1.1
```

If flake input downloads still fail intermittently, prefetch them first and re-run deployment:

```bash
nix --option connect-timeout 60 --option download-attempts 10 \
  --extra-experimental-features "nix-command flakes" \
  flake archive .
```
