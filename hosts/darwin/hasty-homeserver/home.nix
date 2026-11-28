{ inputs, ... }:
{
  launchd.agents.orbstack = inputs.self.lib.darwin.openAppPath "/Applications/OrbStack.app";
}
