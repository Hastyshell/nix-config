{ pkgs, ... }:
{
  home.packages = with pkgs; [
    duf
    ncdu
    doggo
    ipcalc
    tealdeer
    hyperfine
  ];
}
