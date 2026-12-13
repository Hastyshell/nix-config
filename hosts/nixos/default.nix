{
  self,
  inputs,
  withSystem,
  ...
}:
let
  stateVersion = "25.11";
  desktopDefaults = { lib, ... }: {
    custom.linux.desktop = {
      niri.enable = lib.mkDefault true;
      walker.enable = lib.mkDefault true;
      thunar.enable = lib.mkDefault true;
    };
    custom.nixos.desktop.remoteDesktop.sunshine.enable = lib.mkDefault true;
  };

  mkHost =
    {
      hostname,
      username ? "hastyshell",
      fullName ? "Hastyshell",
      email ? "tangsiyang2001@foxmail.com",
      modules,
      homeModules ? [ ],
      globalOptions ? { },
    }:
    let
      shared = [
        self.customOptions
        desktopDefaults
        globalOptions
      ];
    in
    {
      name = hostname;
      value = inputs.nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules =
          shared
          ++ modules
          ++ [
            self.nixosModules.default
            self.nixosModules.desktop
            inputs.home-manager.nixosModules.home-manager
            # https://github.com/nixos/nixpkgs/issues/454884 prevents using readOnlyPkgs.
            ({ config, ... }: {
              nixpkgs.pkgs = withSystem config.nixpkgs.hostPlatform.system ({ pkgs, ... }: pkgs);
            })
            {
              nix.settings.trusted-users = [ username ];
              system.stateVersion = stateVersion;
              networking.hostName = hostname;

              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = { inherit inputs; };
                users.${username} = {
                  imports =
                    shared
                    ++ homeModules
                    ++ [
                      self.homeModules.default
                      self.homeModules.desktop
                      self.homeModules.linux.desktop
                    ];
                  home = {
                    inherit username stateVersion;
                    homeDirectory = "/home/${username}";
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
  flake.nixosConfigurations = builtins.listToAttrs [
    (mkHost (import ./hasty-desktop))
    (mkHost (import ./vmware-desktop))
  ];
}
