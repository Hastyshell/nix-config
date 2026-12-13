{ inputs, ... }:
{
  nix = {
    enable = true;
    registry.nixpkgs.flake = inputs.nixpkgs;
    optimise.automatic = true;
    gc = {
      automatic = true;
      options = "--delete-older-than 30d";
    };
    settings.trusted-users = [ "@admin" ];
  };
}
