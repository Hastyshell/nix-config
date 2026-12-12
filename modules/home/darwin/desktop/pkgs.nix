{ pkgs, ... }:
{
  home.packages = with pkgs; [
    getopt
    intellij-idea
    maccy
    mas
    stats
    betterdisplay
  ];
}
