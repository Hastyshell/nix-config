{ inputs }:
final: prev:
{
  unstable = import inputs.nixpkgs-unstable {
    system = prev.stdenv.hostPlatform.system;
    config.allowUnfree = true;
  };

  inherit (inputs.llm-agents.packages.${final.stdenv.hostPlatform.system})
    antigravity-cli
    chatgpt
    codex
    claude-code
    t3code
    t3code-desktop
    ;

  # Workaround until nixpkgs commit 7d6287b reaches nixos-26.11:
  # mycli 2.20.0 pins pycryptodomex~=3.23.0 while nixpkgs ships 3.24.1.
  mycli = prev.mycli.overridePythonAttrs (old: {
    pythonRelaxDeps = (old.pythonRelaxDeps or [ ]) ++ [ "pycryptodomex" ];
  });
}
// prev.lib.optionalAttrs prev.stdenv.hostPlatform.isLinux {
  # Workaround for https://github.com/NixOS/nixpkgs/issues/599986:
  # Wayback Machine dropped the 2026-11-20 capture of WeChatLinux_*.deb and
  # redirects to an older 2026-11-11 capture, while some CDN edges (including
  # GitHub Actions) omit the x-cos-* HEAD headers checked by nixpkgs' netrcPhase.
  # Fetch directly from upstream with nixpkgs' expected hash until nixpkgs fixes it.
  wechat = prev.wechat.overrideAttrs (
    _: prevAttrs: {
      src = prev.fetchurl {
        url = prevAttrs.passthru.source.upstream.url;
        inherit (prevAttrs.passthru.source.src) hash;
      };
    }
  );
}
// prev.lib.optionalAttrs prev.stdenv.hostPlatform.isDarwin {
  # Workaround for nixos-26.11 on aarch64-darwin:
  # ffmpeg-full pulls in whisper-cpp -> llama-cpp 1.0.0, whose
  # test-quant-type-selection CTest fails; unstable ships llama-cpp 1.1.1
  # and has prebuilt binaries in cache.nixos.org.
  inherit (final.unstable) ffmpeg-full;
}
