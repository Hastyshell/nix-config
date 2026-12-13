{
  self,
  inputs,
  withSystem,
  ...
}:
let
  stateVersion = "25.11";
  mkHome =
    {
      username,
      homeDirectory,
      fullName,
      email,
      system,
      homeModules,
      ...
    }:
    withSystem system (
      { pkgs, ... }:
      inputs.home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = { inherit inputs; };
        modules = homeModules ++ [
          {
            home = {
              inherit username homeDirectory stateVersion;
            };
            programs.git.settings.user = {
              name = fullName;
              inherit email;
            };
          }
        ];
      }
    );

  homes = [
    (import ./hasty-earningd { inherit self; })
    (import ./hasty-dev-server { inherit self; })
  ];
in
{
  flake.homeConfigurations = builtins.listToAttrs (
    map (home: {
      name = home.hostname;
      value = mkHome home;
    }) homes
  );
}
