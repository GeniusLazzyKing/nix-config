# nix-config

zzy 的 NixOS / nix-darwin / Home Manager 配置（flake），桌面为 **niri + Noctalia**，跟踪 `nixos-unstable`。目录骨架与 [ryan4yin/nix-config](https://github.com/ryan4yin/nix-config) 对齐。

## 常用命令

```sh
just test         # 求值自检（只算 drvPath）：t430
just switch       # 重建并切换本机（flake 目标取当前 hostname）
just build        # 只构建不切换
just darwin-switch # macOS：darwin-rebuild switch --flake .#mac
just darwin-build  # macOS：只构建不切换
just update       # 更新 flake.lock
just gc           # 垃圾回收
```

## 装配流程

```
flake.nix                          inputs: nixpkgs(unstable) / home-manager / noctalia / nix-darwin
  └─ outputs/default.nix           组装层：合并各架构目录，args = { inputs, mylib, myvars }
       ├─ outputs/x86_64-linux/    按架构分目录，自动加载 src/ 下每个文件
       │    └─ src/<host>.nix      ★ 一机一文件：mylib.nixosSystem { ... }
       │         ├─ lib/nixosSystem.nix          nixosSystem + home-manager 接线
       │         ├─ modules/nixos                可复用 NixOS 模块聚合器（base 基线）
       │         ├─ hosts/<host>                 主机装配入口（系统层，平铺）
       │         └─ home-manager 桥接（home-modules）
       │              └─ home/hosts/linux/<host>.nix   用户层装配入口
       │                   ├─ home/base/    三端通用：home.nix 身份 / core / tui
       │                   └─ home/linux/   平台专属：gui.nix 入口 + gui/（桌面机）
       └─ outputs/darwin/          macOS 同构（目录名不带架构，架构写在 src/<host>.nix）
            └─ src/<host>.nix      ★ mylib.macosSystem { system = "aarch64-darwin"; ... }
                 ├─ lib/macosSystem.nix           darwinSystem + home-manager 接线
                 ├─ modules/darwin                可复用 nix-darwin 模块聚合器（base 基线）
                 ├─ hosts/<host>                 主机装配入口（系统层，平铺）
                 └─ home/hosts/darwin/<host>.nix 用户层装配入口（含 home.homeDirectory）
```

## 目录结构

### `outputs/` — flake 输出组装层（外壳，按架构分目录）

| 路径 | 作用 |
| --- | --- |
| `default.nix` | 构建 `mylib` / `myvars`，合并各架构输出；`formatter`（nix fmt）；`lib`（调试用） |
| `<arch>/default.nix` | 自动加载 `src/` 下每个 `.nix` 并合并（新机器放进 src/ 即生效，无需登记） |
| `<arch>/src/<host>.nix` | **★ 一台机器一个文件**：调 `mylib.nixosSystem` 传 `nixos-modules` / `home-modules` |
| `darwin/` | macOS 平台：目录名不带架构（架构写在 `darwin/src/<host>.nix` 的 `system`），其余同构 |

### `hosts/` — 一机一目录（内核，平铺）

当前主机见 [hosts/README.md](hosts/README.md)（`t430`：desktop / Intel / niri + Noctalia；`mac`：macOS / nix-darwin）。

每台机器的内部结构（以 `hosts/t430/` 为例）：

| 路径 | 作用 |
| --- | --- |
| `default.nix` | 装配入口：imports 清单 + 时区 / stateVersion（值取自 `myvars`） |
| `hardware-configuration.nix` | **禁改区**（`nixos-generate-config` 生成） |
| `boot.nix` | systemd-boot（保留 5 代）+ EFI 变量 |
| `nix.nix` | Nix 设置：清华/中科大/官方缓存源、flakes 实验特性 |
| `networking.nix` | 主机名、NetworkManager |
| `services.nix` | flatpak / openssh / printing(CUPS) |
| `audio.nix` | PipeWire 音频栈 + rtkit |
| `fonts.nix` | Maple Mono / Noto CJK / emoji 字体与默认家族 |
| `i18n.nix` | locale（en_US + zh_CN）、fcitx5 中文输入法 |
| `bluetooth.nix` / `power.nix` | 蓝牙；电源管理（logind、UPower、power-profiles-daemon） |
| `users.nix` | zzy 账号（wheel、networkmanager 组） |
| `packages.nix` | 系统兜底软件包（git / wget）+ `allowUnfree`；**日常工具在用户层** |

机器角色（桌面/服务器）由 `default.nix` import `modules/nixos/` 下对应角色模块表达（t430 → `desktop.nix`）。

### `modules/` — 可复用系统模块（与机器无关；用户层不在这里，在顶层 `home/`）

| 路径 | 作用 |
| --- | --- |
| `base/` | 三端（NixOS / nix-darwin / HM）共享模块（预留，出现更多 macOS 主机时再抽） |
| `nixos/default.nix` | NixOS 模块聚合器：默认只含 `./base` |
| `nixos/base/` | NixOS 系统基线（含 overlays 接线；nix.gc 等通配策略待填充） |
| `nixos/desktop.nix` | 桌面角色（niri 会话开关），由桌面机显式 import |
| `darwin/default.nix` | nix-darwin 模块聚合器：默认只含 `./base` |
| `darwin/base/` | macOS 系统基线：flakes 开关、`allowUnfree`、自动 GC |

### `lib/` — mylib 统一入口

| 文件 | 作用 |
| --- | --- |
| `default.nix` | mylib 入口 |
| `nixosSystem.nix` | `nixosSystem` + home-manager 接线（新增机器不用改这里） |
| `macosSystem.nix` | `darwinSystem` + home-manager 接线（显式 `nixpkgs.hostPlatform`） |

### `home/` — 用户层（单用户 zzy，按平台组织）

| 路径 | 作用 |
| --- | --- |
| `base/home.nix` | 「我是谁」：username / stateVersion（值来自 `vars/`，全 flake 唯一声明处） |
| `base/core/` | 三端最小环境：会话环境变量（EDITOR/VISUAL）、fish / starship / git / wget；`fish/` 子目录是 fish 个人配置（原样链接；`fish_variables` 是状态文件，不纳管） |
| `base/tui/` | 终端工具：neovim / eza / fzf / ripgrep / btop / fastfetch / claude-code |
| `linux/core.nix` | Linux 无桌面装配入口（服务器用） |
| `linux/gui.nix` + `linux/gui/` | Linux 桌面入口 + 图形应用：kitty / qutebrowser / vesktop / fuzzel / noctalia；`gui/niri/` 是 niri 会话配置 |
| `hosts/linux/t430.nix` | t430 的用户层装配入口（机器专属用户配置写这里） |
| `hosts/darwin/mac.nix` | mac 的用户层装配入口（三端通用 + `home.homeDirectory`） |

### 其余顶层目录

| 路径 | 作用 |
| --- | --- |
| `vars/` | 全局不变量（username、timeZone、stateVersion），以 `myvars` 注入所有模块；新代码优先引用 |
| `overlays/` | 只改包（override / 补丁），不写配置；由 `modules/nixos/base/overlays.nix` 接线 |
| `secrets/` | 只放密文（agenix / sops-nix）+ 接收者规则，**禁止明文** |
| `tests/` | 求值自检用例（只求值不构建；手动命令见文件头注释） |
| `docs/` | 主题文档：BACKUP / NETWORK / SECURITY / WORKAROUNDS |
| `Justfile` | 常用命令（见上） |
| `CLAUDE.md` | 架构指南：改动前先想清属于哪一层 |

## macOS 首次装机（nix-darwin）

nix-darwin 没有安装器，顺序是：先装单用户 Nix，再用 flake 里的配置接管系统。

```sh
# 1. 装 Nix（官方脚本；装完重开终端，确认多用户模式）
sh <(curl -L https://nixos.org/nix/install)

# 2. 拉配置
git clone git@github.com:GeniusLazzyKing/nix-config.git ~/nix-config
cd ~/nix-config

# 3. 第一次：还没有 darwin-rebuild，先借 nix-darwin 自带的
nix flake update nix-darwin        # 把 nix-darwin 写进 flake.lock
nix flake check
sudo nix run nix-darwin/nix-darwin#darwin-rebuild -- switch --flake .#mac

# 4. 之后日常
just darwin-switch
```

注意：

- `outputs/darwin/src/mac.nix` 里的 `system` 默认 `aarch64-darwin`（Apple Silicon）；Intel Mac 改成 `x86_64-darwin`。
- `system.stateVersion` 取 `vars/defaults.nix` 的 `darwinStateVersion`（整数），第一次装完照 `darwin-rebuild` 的提示核对一次，别再改。
- Homebrew 没有纳入（要用就自己 `brew`，或用 nix-darwin 的 `homebrew` 模块再加）。

## 新增机器

### NixOS

1. 在 `outputs/x86_64-linux/src/` 加 `<name>.nix`（参照 `t430.nix`），自动加载无需登记
2. 建 `hosts/<name>/` 目录（平铺，参照 t430）
3. 建 `home/hosts/linux/<name>.nix`（桌面 imports `../../linux/gui.nix`，服务器 imports `../../linux/core.nix`）
4. 在 `hosts/README.md` 登记一行

### macOS

1. 在 `outputs/darwin/src/` 加 `<name>.nix`（参照 `mac.nix`），`system` 写真实架构
2. 建 `hosts/<name>/` 目录（`default.nix` 里 `scanPaths ./` 自动加载）
3. 建 `home/hosts/darwin/<name>.nix`（imports `base/home.nix` + `base/core` + `base/tui`，并设 `home.homeDirectory`）
4. 在 `hosts/README.md` 登记一行
