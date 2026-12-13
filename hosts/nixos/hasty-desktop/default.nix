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
    self.homeModules.desktop
    self.homeModules.linux.desktop
  ];
  globalOptions.custom = {
    nixos.secureBoot.lanzaboote.enable = true;
    linux.desktop.niri.enable = true;
    linux.desktop.walker.enable = true;
    nixos.desktop.displayManager = "greetd";
    linux.desktop.thunar.enable = true;
    # linux.desktop.swayidle.enable = true;
    nixos.desktop.remoteDesktop.sunshine.enable = true;
    nixos.graphics.nvidia.enable = true;
    linux.desktop.waybar.enable = true;
  };
}
