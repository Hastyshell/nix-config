let
  # for security reasons, do not load neovim's user config
  # since EDITOR may be used to edit some critical files
  vimCmd = "nvim --clean";
in
{
  imports = [
    ./fonts.nix
    ./homebrew.nix
    ./nix.nix
    ./pkgs.nix
    ./system-defaults.nix
  ];

  time.timeZone = "Asia/Shanghai";

  programs.zsh.enable = true;

  environment.variables.EDITOR = vimCmd;
  environment.shellAliases = {
    vim = vimCmd;
  };
}
