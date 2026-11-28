{ config, inputs, ... }:
let
  inherit (inputs.self.lib.darwin) openAppPath openAppPathWithArgs;
  homeManagerApps = "${config.home.homeDirectory}/${config.targets.darwin.copyApps.directory}";

  openHomeManagerApp = name: openAppPath "${homeManagerApps}/${name}.app";
  openForegroundHomeManagerApp = name: openAppPathWithArgs [ ] "${homeManagerApps}/${name}.app";
in
{
  launchd.agents = {
    clash-verge = openAppPath "/Applications/Clash Verge.app";
    maccy = openForegroundHomeManagerApp "Maccy";
    stats = openHomeManagerApp "Stats";
    tailscale = openAppPath "/Applications/Tailscale.app";
  };
}
