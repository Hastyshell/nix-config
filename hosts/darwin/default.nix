{
  self,
  inputs,
  withSystem,
  ...
}:
let
  mkHost =
    {
      hostname,
      username,
      homeDirectory,
      fullName,
      email,
      system,
      modules,
      homeModules,
      globalOptions,
    }:
    {
      name = hostname;
      value = inputs.nix-darwin.lib.darwinSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules = modules ++ [
          globalOptions
          inputs.home-manager.darwinModules.home-manager
          {
            nixpkgs.hostPlatform = system;
            nixpkgs.pkgs = withSystem system ({ pkgs, ... }: pkgs);
            nix.settings.trusted-users = [ username ];

            networking.hostName = hostname;
            networking.localHostName = hostname;
            system.primaryUser = username;
            system.stateVersion = 6;
            users.users.${username}.home = homeDirectory;

            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "bak";
              extraSpecialArgs = { inherit inputs; };
              users.${username} = {
                imports = homeModules ++ [ globalOptions ];
                home.stateVersion = "25.11";
                targets.darwin.copyApps.enable = true;
                programs.git.settings.user = {
                  name = fullName;
                  inherit email;
                };
              };
            };
          }
        ];
      };
    };

  hosts = [
    (import ./hasty-homeserver { inherit self; })
    (import ./hasty-mba { inherit self; })
    (import ./hasty-worker { inherit self; })
  ];
in
{
  flake.darwinConfigurations = builtins.listToAttrs (map mkHost hosts);
}
