{ darwinAutostart, ... }:
{
  launchd.agents.orbstack = darwinAutostart.openAppPath "/Applications/OrbStack.app";
}
