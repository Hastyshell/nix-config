{ pkgs, ... }:
{
  programs.google-chrome = {
    enable = true;
    package =
      if pkgs.stdenv.hostPlatform.isLinux && pkgs.stdenv.hostPlatform.isAarch64 then
        pkgs.chromium
      else
        pkgs.google-chrome;
  };
}
