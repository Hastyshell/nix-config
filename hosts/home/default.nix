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
      hostname,
      username ? "hastyshell",
      homeDirectory ? "/home/${username}",
      fullName ? "Hastyshell",
      email,
      system ? "x86_64-linux",
      homeModules,
    }:
    {
      name = hostname;
      value = withSystem system (
        { pkgs, ... }:
        inputs.home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = { inherit inputs; };
          modules = [
            self.homeModules.default
          ]
          ++ homeModules
          ++ [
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
    };
in
{
  flake.homeConfigurations = builtins.listToAttrs [
    (mkHome (import ./hasty-earningd))
    (mkHome (import ./hasty-dev-server))
  ];
}
