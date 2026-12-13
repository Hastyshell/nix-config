{ self, ... }:
{
  hostname = "hasty-desktop";
  username = "hastyshell";
  homeDirectory = "/home/hastyshell";
  fullName = "Hastyshell";
  email = "tangsiyang2001@foxmail.com";
  modules = [
    self.customOptions
    ./configuration.nix
    self.nixosModules.default
    self.nixosModules.desktop
  ];
  homeModules = [
    self.customOptions
    ./home.nix
    self.homeModules.default
    self.homeModules.linux.cli
    self.homeModules.desktop
    self.homeModules.linux.desktop
  ];
  globalOptions.custom = {
    nixos = {
      secureBoot.lanzaboote.enable = true;
      graphics.nvidia.enable = true;
      desktop.displayManager = "greetd";
      desktop.remoteDesktop.sunshine.enable = true;
    };
    linux.desktop = {
      niri.enable = true;
      walker.enable = true;
      thunar.enable = true;
      waybar.enable = true;
      # swayidle.enable = true;
    };
  };
}
