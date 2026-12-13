# nix-config

[English](./README.md) | 简体中文

个人 Nix flake（`flake-parts`，26.11），统一管理 NixOS Wayland 桌面、基于 `nix-darwin` 的 macOS 主机，以及独立 Home Manager 管理的 Linux 开发服务器，覆盖 `x86_64-linux`、`aarch64-linux` 和 `aarch64-darwin`。

## 截图

![Wayland desktop with Niri and Waybar](assets/screenshot1.png)
![Niri overview](assets/screenshot2.png)

## 主机列表

| 主机 | 平台 | 架构 | 定位与主要特性 |
| --- | --- | --- | --- |
| `hasty-desktop` | NixOS | `x86_64-linux` | 日常主力机：NVIDIA、Lanzaboote 安全启动、Niri、greetd、Waybar、Walker、Thunar、Sunshine |
| `vmware-desktop` | NixOS | `x86_64-linux` | 虚拟机桌面：Niri、greetd、Walker、Thunar、Sunshine（无 NVIDIA、安全启动与 Waybar） |
| `hasty-homeserver` | nix-darwin | `aarch64-darwin` | Mac mini 家庭服务器：与 `hasty-mba` 一致，额外安装 OrbStack 并配置登录自启（[部署指南](./hosts/darwin/README.md)） |
| `hasty-mba` | nix-darwin | `aarch64-darwin` | 个人 MacBook：nix-darwin、Home Manager、nix-homebrew、macOS defaults（[部署指南](./hosts/darwin/README.md)） |
| `hasty-worker` | nix-darwin | `aarch64-darwin` | 工作 Mac：共享 Darwin 基础配置，叠加工作应用与 Zed/Codex 覆盖（[部署指南](./hosts/darwin/README.md)） |
| `hasty-earningd` | Home Manager | `aarch64-linux` | 工作 Coder 开发环境（Rocky Linux 9），独立 CLI 配置（[部署指南](./hosts/home/hasty-earningd/README.md)） |
| `hasty-dev-server` | Home Manager | `x86_64-linux` | 远程 Linux 开发服务器，独立 CLI 配置 |

## 技术栈

- **Shell 与 CLI**：Zsh（Oh My Zsh、自动补全、语法高亮）、Starship（Tokyo Night）、Zellij、Direnv、fzf、ripgrep、fd、jq/yq、btop、Nushell。
- **编辑器**：
  - **Neovim** — 直接引入外部配置 [Hastyshell/diy.nvim](https://github.com/Hastyshell/diy.nvim)（`inputs.nvim-config`），并预装常用 LSP、formatter 与 linter（`nixd`、`lua-language-server`、`stylua`、`nixfmt`、`statix`、`deadnix`、`shellcheck`、`shfmt` 等）。
  - **Zed** — 桌面主机启用；Vim 模式并对齐 `diy.nvim` 键位，Catppuccin Mocha 主题，集成 `nixd`/`rust-analyzer`/`clangd`、direnv 与 Codex ACP。
- **AI 与编码 Agent**：通过 `llm-agents.nix` 提供 Claude Code、Codex、ChatGPT/Codex 桌面端、T3 Code 与 Antigravity CLI。
- **Linux 桌面（Wayland）**：Niri（`niri-flake`）、greetd（可选 SDDM）、Waybar、Walker、Alacritty、mako + avizo、swaylock（可选 swayidle）、kanshi、fcitx5、Thunar、Stylix、Sunshine，以及自定义包（`satty-shot`、`xwechat`、`assets`）。
- **macOS 桌面**：nix-darwin、nix-homebrew（声明式 brew/cask）、macOS 系统偏好与 Dock 布局、iTerm2、Maccy、Stats、IntelliJ IDEA。

## 设计原则

- **声明式、以用户层为核心**：尽量将通用配置沉淀在 Home Manager 中，让同一套 shell、编辑器和 Agent 工作流在 NixOS、macOS 和非 NixOS Linux 上无缝复用。
- **基础系统精简、项目环境隔离**：不在全局预装繁重的语言工具链，优先通过项目级 Nix dev shell 配合 `direnv` 自动加载（不适合 Nix 的项目再回退到容器）。
- **功能开关组合**：通过 [`options/default.nix`](./options/default.nix) 中的自定义开关按机器启停模块（`niri`、`waybar`、`nvidia`、`lanzaboote`、`sunshine` 等）。
- **键盘驱动、克制的 Linux 桌面**：以滚动窗口管理器（Niri）、终端和启动器为核心，状态栏极简偏右上角，整体视觉平静低噪。

## 仓库结构

```text
.
├── flake.nix          # 入口：inputs、flake-parts 组织、formatter、devShell、packages.*
├── hosts/
│   ├── nixos/         # NixOS 主机定义（nixosConfigurations）
│   ├── darwin/        # macOS 主机定义（darwinConfigurations）与部署排障指南
│   └── home/          # 独立 Home Manager 主机定义（homeConfigurations）
├── modules/
│   ├── system/        # 通用、NixOS 与 nix-darwin 系统模块
│   └── home/          # 通用 CLI、跨平台桌面、Linux 桌面与 Darwin 桌面模块
├── options/           # 自定义功能开关（options/default.nix）
├── overlays/          # nixpkgs overlays（llm-agents、mypkgs、包覆盖）
└── pkgs/              # 自定义包（内部 pkgs.mypkgs.*，外部扁平暴露为 packages.*）
```

## 常用命令

以下命令均在仓库根目录执行。

### NixOS

在对应平台的 `hosts` 或 `homes` 列表里注册机器。每台机器单独声明用户身份、主目录和模块。无桌面的 NixOS 主机可在 `modules` 和 `homeModules` 中省略桌面模块，并留空桌面选项。

两台桌面机都显式选择了 greetd。要切换到 SDDM，在该机器的 `globalOptions.custom` 中设置 `nixos.desktop.displayManager = "sddm";`。

```bash
# 首次切换（尚未安装 nh 时）
sudo nixos-rebuild switch --flake .#hasty-desktop

# 日常使用 nh 切换 / 测试（与当前主机名一致时可省略 -H）
nh os switch . -H hasty-desktop
nh os test . -H hasty-desktop
```

### macOS（`nix-darwin`）

```bash
# 首次部署
sudo -E -H nix --extra-experimental-features "nix-command flakes" \
  run .#darwin-rebuild -- switch --flake .#hasty-mba

# 日常重建
sudo darwin-rebuild switch --flake .#hasty-mba
```

首次 `/etc` 接管、Homebrew 已有应用冲突、代理与预取以及配置校验等细节见 [`hosts/darwin/README.md`](./hosts/darwin/README.md)。

### 独立 Home Manager

```bash
nix --extra-experimental-features "nix-command flakes" \
  run .#homeConfigurations.hasty-dev-server.activationPackage
```

`hasty-earningd` 的 Coder 持久化与恢复流程见 [`hosts/home/hasty-earningd/README.md`](./hosts/home/hasty-earningd/README.md)。

### 格式化与检查

```bash
nix fmt
nix flake check --no-build
```

## CI 与二进制缓存

GitHub Actions（[`.github/workflows/ci.yml`](./.github/workflows/ci.yml)）会跳过 Draft PR 和纯文档改动。Nix 相关改动会执行 `nix fmt`、`nix flake check --no-build` 和 NixOS dry-run 评估；修改 `pkgs/` 或 `flake.nix` 时构建自定义包；更新 `flake.lock`（或手动触发 `workflow_dispatch`）时执行完整 NixOS 构建。

CI 与系统 Nix 配置（[`modules/system/common/nix.nix`](./modules/system/common/nix.nix)、[`modules/system/darwin/common/nix.nix`](./modules/system/darwin/common/nix.nix)）均启用了 `https://cache.numtide.com`（配合 `cache.nixos.org` 和 `nix-community.cachix.org`），避免 `llm-agents.nix` 中的大型包（如 `codex`）从源码编译。

## 致谢

- [ryan4yin/nix-config](https://github.com/ryan4yin/nix-config)：许多配置参考自这里。
- [niksingh710/ndots](https://github.com/niksingh710/ndots)：flake 布局启发了本仓库的组织方式。
- [vimjoyer](https://github.com/vimjoyer)：YouTube 视频帮助理解了许多 Nix 核心概念。
- [nix-community/lanzaboote](https://github.com/nix-community/lanzaboote)：解决了与 Windows 双系统共存时的安全启动问题。
- [hercules-ci/flake-parts](https://github.com/hercules-ci/flake-parts)：让整个 flake 的模块化组织更清晰。
- [sodiboo/niri-flake](https://github.com/sodiboo/niri-flake)：让 Niri 配置直接且可复现。
- [basecamp/omarchy](https://github.com/basecamp/omarchy)：参考了其 Linux 桌面审美并借用了两张壁纸。
