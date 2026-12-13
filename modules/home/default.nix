{
  flake.homeModules = {
    default = import ./common;
    desktop = import ./desktop;
    linux = {
      cli = import ./linux/cli.nix;
      desktop = import ./linux/desktop;
      # server = import ./linux/server;
    };
    darwin = {
      desktop = import ./darwin/desktop;
    };
  };
}
