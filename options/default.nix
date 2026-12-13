{
  flake.customOptions =
    { lib, ... }:
    {
      options.custom = {
        nixos = {
          secureBoot.lanzaboote.enable = lib.mkEnableOption "Lanzaboote";
          graphics.nvidia.enable = lib.mkEnableOption "NVIDIA graphics";
          desktop.displayManager = lib.mkOption {
            type = lib.types.nullOr (
              lib.types.enum [
                "greetd"
                "sddm"
              ]
            );
            default = null;
            description = "Display manager to enable, or null to leave it unconfigured.";
          };
          desktop.remoteDesktop.sunshine.enable = lib.mkEnableOption "Sunshine";
        };
        linux.desktop = {
          niri.enable = lib.mkEnableOption "Niri";
          walker.enable = lib.mkEnableOption "Walker";
          waybar.enable = lib.mkEnableOption "Waybar";
          thunar.enable = lib.mkEnableOption "Thunar";
          swayidle.enable = lib.mkEnableOption "swayidle";
        };
      };
    };
}
