let
  openAppPathWithArgs = openArgs: appPath: {
    enable = true;
    config = {
      ProgramArguments = [ "/usr/bin/open" ] ++ openArgs ++ [ appPath ];
      RunAtLoad = true;
    };
  };

  openAppPath = openAppPathWithArgs [ "-gj" ];
in
{
  flake = {
    homeModules = {
      default = import ./common;
      desktop = import ./desktop;
      linux = {
        desktop = import ./linux/desktop;
        # server = import ./linux/server;
      };
      darwin = {
        desktop = import ./darwin/desktop;
      };
    };

    lib.darwin = {
      inherit openAppPath openAppPathWithArgs;
    };
  };
}
