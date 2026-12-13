let
  # for security reasons, do not load neovim's user config
  # since EDITOR may be used to edit some critical files
  vimCmd = "nvim --clean";
in
{
  imports = [
    ./nix.nix
    ./pkgs.nix
  ];

  programs.zsh.enable = true;

  environment.variables.EDITOR = vimCmd;
  environment.shellAliases.vim = vimCmd;
}
