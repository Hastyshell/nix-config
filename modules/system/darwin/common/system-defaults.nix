{ config, ... }:
let
  username = config.system.primaryUser;
  homeDirectory = config.users.users.${username}.home;
  dockApps = [
    "/System/Applications/Apps.app"
    "/Applications/Clash Verge.app"
    "${homeDirectory}/Applications/Home Manager Apps/Google Chrome.app"
    "${homeDirectory}/Applications/Home Manager Apps/T3 Code (Beta).app"
    "${homeDirectory}/Applications/Home Manager Apps/iTerm2.app"
    "${homeDirectory}/Applications/Home Manager Apps/Zed.app"
    "/Applications/WeChat.app"
    "/System/Applications/Messages.app"
    "/System/Applications/Mail.app"
    "/System/Applications/Maps.app"
    "/System/Applications/Calendar.app"
    "/System/Applications/Phone.app"
    "/System/Applications/iPhone Mirroring.app"
    "/System/Applications/System Settings.app"
  ];
in
{
  system.keyboard = {
    enableKeyMapping = true;
    remapCapsLockToControl = true;
  };

  system.defaults = {
    dock = {
      autohide = true;
      largesize = 64;
      magnification = true;
      orientation = "bottom";
      persistent-apps = map (app: { inherit app; }) dockApps;
      persistent-others = [ ];
      show-recents = false;
      tilesize = 56;
    };

    finder = {
      AppleShowAllExtensions = true;
      AppleShowAllFiles = true;
      FXEnableExtensionChangeWarning = false;
      FXPreferredViewStyle = "Nlsv";
      NewWindowTarget = "Home";
      ShowPathbar = true;
      ShowStatusBar = true;
      _FXSortFoldersFirst = true;
    };

    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      AppleInterfaceStyleSwitchesAutomatically = false;
      AppleMeasurementUnits = "Centimeters";
      AppleMetricUnits = 1;
      ApplePressAndHoldEnabled = false;
      AppleShowAllExtensions = true;
      AppleShowAllFiles = true;
      AppleTemperatureUnit = "Celsius";
      InitialKeyRepeat = 10;
      KeyRepeat = 1;
      _HIHideMenuBar = false;
      "com.apple.swipescrolldirection" = false;
    };

    CustomUserPreferences = {
      NSGlobalDomain = {
        AppleLanguages = [
          "zh-Hans-US"
          "en-US"
        ];
        AppleLocale = "zh-Hans_US";
      };
      "com.apple.desktopservices" = {
        DSDontWriteNetworkStores = true;
        DSDontWriteUSBStores = true;
      };
    };

    CustomSystemPreferences = {
      "/Library/Preferences/.GlobalPreferences" = {
        AppleLanguages = [
          "zh-Hans-US"
          "en-US"
        ];
        AppleLocale = "zh_Hans_US";
        Country = "US";
      };
      "/Library/Preferences/com.google.Chrome" = {
        DnsOverHttpsMode = "off";
        WebRtcIPHandling = "default_public_interface_only";
      };
    };

    screencapture = {
      location = "${homeDirectory}/Pictures";
    };

    trackpad = {
      Clicking = true;
    };
  };

  system.activationScripts.postActivation.text = ''
    chflags nohidden "${homeDirectory}/Library" || true
    chmod 644 /Library/Preferences/.GlobalPreferences.plist 2>/dev/null || true
    chmod 644 /Library/Preferences/com.google.Chrome.plist 2>/dev/null || true
    killall cfprefsd 2>/dev/null || true
  '';
}
