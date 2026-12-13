{ inputs, ... }:
{
  nix = {
    enable = true;
    registry.nixpkgs.flake = inputs.nixpkgs;
    gc = {
      automatic = true;
      options = "--delete-older-than 30d";
    };
    settings.trusted-users = [ "@admin" ];
  };
}
