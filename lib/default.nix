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
  flake.lib.darwin = {
    inherit openAppPath openAppPathWithArgs;
  };
}
