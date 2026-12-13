{
  hostname = "hasty-homeserver";
  modules = [ ./configuration.nix ];
  homeModules = [ ./home.nix ];
}
