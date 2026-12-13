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
      username ? "hastyshell",
      fullName ? "Hastyshell",
      email ? "tangsiyang2001@gmail.com",
      system ? "aarch64-darwin",
      modules ? [ ],
      homeModules ? [ ],
    }:
    let
      homeDirectory = "/Users/${username}";
    in
    {
      name = hostname;
      value = inputs.nix-darwin.lib.darwinSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules = modules ++ [
          self.darwinModules.default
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
                imports = homeModules ++ [
                  self.homeModules.default
                  self.homeModules.desktop
                  self.homeModules.darwin.desktop
                ];
                targets.darwin.copyApps.enable = true;
                home = {
                  inherit username homeDirectory;
                  stateVersion = "25.11";
                };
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
in
{
  flake.darwinConfigurations = builtins.listToAttrs [
    (mkHost (import ./hasty-homeserver))
    (mkHost (import ./hasty-mba))
    (mkHost (import ./hasty-worker))
  ];
}
