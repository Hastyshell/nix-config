{ lib, pkgs, ... }:
{
  home.packages = [ pkgs.codex ];
  home.sessionVariables.CODEX_CLI_PATH = lib.getExe pkgs.codex;
}
