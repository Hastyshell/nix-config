{
  hostname = "hasty-desktop";
  modules = [ ./configuration.nix ];
  globalOptions.custom = {
    nixos.secureBoot.lanzaboote.enable = true;
    nixos.graphics.nvidia.enable = true;
    linux.desktop.waybar.enable = true;
  };
}
