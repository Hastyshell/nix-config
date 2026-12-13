{ lib, ... }:
{
  time.timeZone = "Asia/Shanghai";

  homebrew.casks = [
    "baidunetdisk"
    "orbstack"
  ];

  services.openssh = {
    enable = true;
    extraConfig = ''
      UseDNS no
    '';
  };

  power = {
    restartAfterFreeze = true;
    restartAfterPowerFailure = true;
    sleep = {
      computer = "never";
      harddisk = "never";
      allowSleepByPowerButton = false;
    };
  };

  # Apple Silicon macOS deprecates parts of `systemsetup`; enforce power settings via `pmset` too.
  system.activationScripts.postActivation.text = lib.mkAfter ''
    for setting in \
      "sleep 0" \
      "disksleep 0" \
      "standby 0" \
      "autopoweroff 0" \
      "tcpkeepalive 1" \
      "ttyskeepawake 1" \
      "womp 1" \
      "autorestart 1"; do
      # shellcheck disable=SC2086
      /usr/bin/pmset -a $setting 2>/dev/null || true
    done
  '';
}
