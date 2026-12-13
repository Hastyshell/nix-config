{ pkgs, ... }:
{
  imports = [
    ./chrome.nix
    ./networking.nix
    ./peripherals.nix
    ./stylix.nix
    ./niri.nix
    ./sddm.nix
    ./greetd.nix
    ./nvidia.nix
    ./thunar.nix
    ./sunshine.nix
  ];

  services.flatpak.enable = true;

  services.xserver = {
    enable = true;
    xkb = {
      layout = "us";
      variant = "";
      options = "ctrl:nocaps";
    };
  };

  console.useXkbConfig = true;

  xdg.terminal-exec = {
    enable = true;
    package = pkgs.xdg-terminal-exec;
    settings =
      let
        terminals = [
          # NOTE: We have add these packages at user level
          "Alacritty.desktop"
        ];
      in
      {
        niri = terminals;
        default = terminals;
      };
  };

  security.pam.services.swaylock = { };
}
