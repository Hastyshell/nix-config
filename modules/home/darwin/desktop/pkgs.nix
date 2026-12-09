{ pkgs, ... }:
{
  home.packages = with pkgs; [
    getopt
    jetbrains.idea
    maccy
    mas
    stats
    unstable.betterdisplay
  ];
}
