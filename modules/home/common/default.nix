{ lib, pkgs, ... }:
{
  imports = [
    ./pkgs.nix
    ./zsh.nix
    ./starship
    ./zellij
    ./neovim.nix
    ./fzf.nix
    ./git.nix
    ./direnv.nix
    ./codex.nix
    ./claude.nix
    ./t3code.nix
    ./antigravity.nix
    ./node.nix
  ];

  xresources.properties = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    "Xcursor.size" = 32;
    "Xft.dpi" = 192;
  };
}
