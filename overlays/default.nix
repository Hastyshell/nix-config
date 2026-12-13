{ inputs, ... }:
[
  (
    final: prev:
    let
      unstable = import inputs.nixpkgs-unstable {
        system = prev.stdenv.hostPlatform.system;
        config.allowUnfree = true;
      };
    in
    {
      mypkgs = import ../pkgs { pkgs = final; };
      # Workaround until nixpkgs commit 7d6287b reaches nixos-26.11:
      # mycli 2.20.0 pins pycryptodomex~=3.23.0 while nixpkgs ships 3.24.1.
      mycli = prev.mycli.overridePythonAttrs (old: {
        pythonRelaxDeps = (old.pythonRelaxDeps or [ ]) ++ [ "pycryptodomex" ];
      });
    }
    // prev.lib.optionalAttrs prev.stdenv.hostPlatform.isDarwin {
      # Workaround for nixos-26.11 on aarch64-darwin:
      # ffmpeg-full pulls in whisper-cpp -> llama-cpp 1.0.0, whose
      # test-quant-type-selection CTest fails; unstable ships llama-cpp 1.1.1
      # and has prebuilt binaries in cache.nixos.org.
      inherit (unstable) ffmpeg-full;
    }
  )
  (final: _prev: {
    inherit (inputs.llm-agents.packages.${final.stdenv.hostPlatform.system})
      antigravity-cli
      chatgpt
      codex
      claude-code
      t3code
      t3code-desktop
      ;
  })
]
