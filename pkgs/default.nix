{ pkgs, ... }:
let
  inherit (pkgs) lib stdenv;
in
{
  assets = pkgs.callPackage ./assets { };
}
// lib.optionalAttrs stdenv.hostPlatform.isLinux {
  satty-shot = pkgs.callPackage ./satty-shot { };
  xwechat = pkgs.callPackage ./wechat { };
}
// lib.optionalAttrs stdenv.hostPlatform.isDarwin {
}
