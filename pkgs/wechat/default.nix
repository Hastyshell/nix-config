{
  lib,
  buildFHSEnv,
  stdenvNoCC,
  wechat,
}:
let
  pname = "wechat";
  inherit (wechat) version;
in
buildFHSEnv {
  inherit pname version;
  meta = wechat.meta // {
    maintainers = with lib.maintainers; [ hastyshell ];
    platforms = [
      "aarch64-linux"
      "x86_64-linux"
    ];
  };

  runScript = lib.getExe wechat;

  extraInstallCommands = ''
    mv "$out/bin/${pname}" "$out/bin/.${pname}-bwrap"
    cat > "$out/bin/${pname}" <<EOF
    #!${stdenvNoCC.shell}
    "$out/bin/.${pname}-bwrap" "\$@"
    EOF
    chmod +x "$out/bin/${pname}"

    mkdir -p "$out/share/applications"
    cp -r "${wechat}/share/icons" "$out/share/"

    cat > "$out/share/applications/${pname}.desktop" <<EOF
    [Desktop Entry]
    Exec=${pname}
    Icon=wechat
    Name=wechat
    Terminal=false
    Type=Application
    Version=${version}
    EOF
  '';

  # Add these root paths to FHS sandbox to prevent WeChat from accessing them by default
  # Adapted from https://aur.archlinux.org/cgit/aur.git/tree/wechat-universal.sh?h=wechat-universal-bwrap
  extraPreBwrapCmds = ''
    WECHAT_PERSIST_DIR="''${HOME}/.xwechat"

    WECHAT_DATA_DIR="''${WECHAT_PERSIST_DIR}/WeChat_Data"

    # Using ''${WECHAT_DATA_DIR} as Wechat Data folder
    WECHAT_HOME_DIR="''${WECHAT_DATA_DIR}/home"
    WECHAT_FILES_DIR="''${WECHAT_DATA_DIR}/xwechat_files"

    mkdir -p "''${WECHAT_FILES_DIR}"
    mkdir -p "''${WECHAT_HOME_DIR}"
    ln -snf "''${WECHAT_FILES_DIR}" "''${WECHAT_HOME_DIR}/xwechat_files"
  '';
  extraBwrapArgs = [
    "--tmpfs /home"
    "--tmpfs /root"
    # format: --bind <host-path> <sandbox-path>
    "--bind \${WECHAT_HOME_DIR} \${HOME}"
    "--bind \${WECHAT_FILES_DIR} \${WECHAT_FILES_DIR}"
    "--chdir \${HOME}"
    # wechat-universal only supports xcb reliably in this setup
    "--setenv QT_QPA_PLATFORM xcb"
    # Prevent nixpkgs' wechat wrapper from defaulting QT_AUTO_SCREEN_SCALE_FACTOR=1
    "--setenv QT_AUTO_SCREEN_SCALE_FACTOR 0"
    "--setenv QT_SCALE_FACTOR 1.25"
    # use fcitx as IME
    "--setenv QT_IM_MODULE fcitx"
    "--setenv GTK_IM_MODULE fcitx"
  ];
  chdirToPwd = false;
  unshareNet = false;
  unshareIpc = true;
  unsharePid = true;
  unshareUts = true;
  unshareCgroup = true;
  privateTmp = true;
}
