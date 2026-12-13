{ pkgs, ... }:
{
  # NixOS already includes curl in its core packages.
  environment.systemPackages = [ pkgs.curl ];
}
