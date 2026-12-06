{ pkgs, ... }:
{
  home.packages = with pkgs; [
    jetbrains.idea
    getopt
    maccy
    mas
    stats
  ];
}
