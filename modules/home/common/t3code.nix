{ pkgs, ... }:
{
  programs.t3code = {
    enable = true;
    package = pkgs.t3code;
  };

  home.sessionVariables = {
    T3CODE_TELEMETRY_ENABLED = "false";
    T3CODE_OTEL_SDK_DISABLED = "true";
  };
}
