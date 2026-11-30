{ pkgs, ... }:
{
  home.packages = [
    pkgs.bun
    # Match the Coder deployment at https://coder.pingcap.net.
    (pkgs.coder.overrideAttrs (
      finalAttrs: _: {
        version = "2.33.3";
        src = pkgs.fetchurl {
          url =
            "https://github.com/coder/coder/releases/download/v${finalAttrs.version}"
            + "/coder_${finalAttrs.version}_darwin_arm64.zip";
          hash = "sha256-1IG+Sa8sMRIFpqg1mLyjo1bdmL0g+qKuL9TCRqJaz5g=";
        };
      }
    ))
  ];

  # codex-acp 0.13 rejects this host's service_tier = "priority" spelling.
  # Use its equivalent spelling only for Zed, leaving the global Codex config alone.
  # https://developers.openai.com/api/docs/guides/fast-mode
  programs.zed-editor.userSettings.agent_servers.Codex.args = [
    "-c"
    ''service_tier="fast"''
  ];
}
