{ pkgs, ... }:
{
  home.packages = with pkgs; [
    xdg-utils # provides cli tools such as `xdg-mime` `xdg-open`
    xdg-user-dirs
    libnotify
    papirus-icon-theme
    hicolor-icon-theme
    awww
    file-roller
    udiskie
    wtype
    wl-clipboard
    localsend

    chatgpt
    mypkgs.xwechat
    mypkgs.satty-shot
    feishu
    libreoffice
  ];

}
