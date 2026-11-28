{ config, ... }:
{
  launchd.agents.orbstack = config.lib.darwinAutostart.openAppPath "/Applications/OrbStack.app";
}
