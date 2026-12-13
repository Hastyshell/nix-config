{
  self,
  inputs,
  withSystem,
  ...
}:
let
  stateVersion = "25.11";

  mkHost =
    {
      hostname,
      username,
      homeDirectory,
      fullName,
      email,
      modules,
      homeModules,
      globalOptions,
    }:
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = modules ++ [
        globalOptions
        inputs.home-manager.nixosModules.home-manager
        # https://github.com/nixos/nixpkgs/issues/454884 prevents using readOnlyPkgs.
        (
          { config, ... }:
          {
            nixpkgs.pkgs = withSystem config.nixpkgs.hostPlatform.system ({ pkgs, ... }: pkgs);
          }
        )
        {
          nix.settings.trusted-users = [ username ];
          users.users.${username}.home = homeDirectory;
          system.stateVersion = stateVersion;
          networking.hostName = hostname;

          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            extraSpecialArgs = { inherit inputs; };
            users.${username} = {
              imports = homeModules ++ [ globalOptions ];
              home.stateVersion = stateVersion;
              programs.git.settings.user = {
                name = fullName;
                inherit email;
              };
            };
          };
        }
      ];
    };

  hosts = [
    (import ./hasty-desktop { inherit self; })
    (import ./vmware-desktop { inherit self; })
  ];
in
{
  flake.nixosConfigurations = builtins.listToAttrs (
    map (host: {
      name = host.hostname;
      value = mkHost host;
    }) hosts
  );
}
