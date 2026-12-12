{
  lib,
  config,
  pkgs,
  inputs,
  ...
}:
{

  imports = [ inputs.niri.nixosModules.niri ];

  config = lib.mkIf config.custom.linux.desktop.wm.niri.enable {
    programs.niri = {
      enable = true;
      # niri-flake's overlay packages still assert removed libdisplay-info_0_2 on 26.11;
      # use nixpkgs' niri package directly while keeping niri-flake's module & KDL settings.
      package = pkgs.niri;
    };

    environment.sessionVariables.NIXOS_OZONE_WL = "1";

    # polkit agent
    security.soteria.enable = true;

    xdg.portal = {
      enable = true;

      # Sets environment variable NIXOS_XDG_OPEN_USE_PORTAL to 1
      # This will make xdg-open use the portal to open programs,
      # which resolves bugs involving programs opening inside FHS envs or with unexpected env vars set from wrappers.
      # xdg-open is used by almost all programs to open a unknown file/uri
      # alacritty as an example, it use xdg-open as default, but you can also custom this behavior
      # and vscode has open like `External Uri Openers`
      xdgOpenUsePortal = true;

      # ls /run/current-system/sw/share/xdg-desktop-portal/portals/
      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk # enable file picker and URI opening
        xdg-desktop-portal-gnome # for screensharing
        xdg-desktop-portal-hyprland # for screensharing
      ];

      config.common.default = [
        "gtk"
        "gnome"
      ];
    };
  };

}
