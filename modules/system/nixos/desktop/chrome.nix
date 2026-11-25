{
  # Manages /etc/{opt/chrome,chromium,brave}/policies/managed/extra.json
  # without installing the Chromium browser package (Chrome is installed via Home Manager).
  programs.chromium = {
    enable = true;
    extraOpts = {
      DnsOverHttpsMode = "off";
      WebRtcIPHandling = "default_public_interface_only";
    };
  };
}
