{ self, ... }:
{
  hostname = "hasty-homeserver";
  username = "hastyshell";
  fullName = "Hastyshell";
  email = "tangsiyang2001@gmail.com";

  modules = [
    self.customOptions
    ./configuration.nix
    self.darwinModules.default
  ];

  homeModules = [
    self.customOptions
    ./home.nix
    self.homeModules.default
    self.homeModules.desktop
    self.homeModules.darwin.desktop
  ];

  globalOptions = { };
}
