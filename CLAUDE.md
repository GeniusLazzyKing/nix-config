# 架构指南

改动前先想清属于哪一层（目录骨架与 ryan4yin/nix-config 对齐）：

- `outputs/` — 外壳：flake 输出组装层，**按平台分目录**。`outputs/<arch>/default.nix` 自动加载 `src/` 下每个文件并合并。**新增机器：在 `outputs/<arch>/src/` 加一个 `<name>.nix`**（再建 `hosts/<name>/` 和 `home/hosts/<platform>/<name>.nix`）。NixOS 用架构名（`x86_64-linux`），macOS 用 `outputs/darwin/`（目录名不带架构，架构写在 `src/<host>.nix` 的 `system` 里）。新架构的机器出现时，建目录并在 `outputs/default.nix` 的合并清单加一行。
- `hosts/` — 内核（系统层）：一台机器一个目录，**平铺**（不分子目录）。`default.nix` 是装配入口：imports 清单 + 时区 / stateVersion 等本机零散项；`hardware-configuration.nix` 是**禁改区**（安装器生成）；其余按关注点一文件（boot / networking / i18n / …）。机器角色（桌面 / 服务器）由 `default.nix` import `modules/nixos/` 对应角色模块表达。
- `modules/` — 可复用系统模块，与机器无关。`base/` 三端共享（出现更多 macOS 主机时再抽）；`nixos/` NixOS 专属：`base/` 基线默认进聚合器，角色 / 能力模块（如 `desktop.nix`）由需要的主机显式 import；`darwin/` macOS 专属，同构（`base/` 基线：flakes、allowUnfree、GC）。**用户层模块不在此处，在顶层 `home/`**。
- `home/` — 用户层（单用户 zzy，按平台组织）：`base/` 三端通用（`home.nix` 身份 + `core/` 最小环境 + `tui/` 终端工具）；`linux/`、`darwin/` 平台专属（桌面走 `linux/gui.nix`，服务器走 `linux/core.nix`，mac 走 `base/*`）；`hosts/` 每台机器的用户装配入口（`hosts/linux/<host>.nix`、`hosts/darwin/<host>.nix`；机器专属的用户配置写这里）。个人 dotfiles 就近放所在层（如 `base/core/fish/`、`linux/gui/niri/`）。**与 `modules/` 严格隔离**。
- `lib/` — mylib 统一入口，构建器按平台一个文件：`nixosSystem.nix`（nixosSystem + home-manager 接线）、`macosSystem.nix`（darwinSystem + home-manager 接线，显式 `nixpkgs.hostPlatform`）。
- `vars/` — 全局不变量（username / timeZone / stateVersion / darwinStateVersion），经 specialArgs 以 **`myvars`** 注入所有模块；新代码引用 `myvars.*` 而非写字面值。
- `overlays/` — 只改包不写配置，由 `modules/nixos/base/overlays.nix` 接线。
- `secrets/` — 只放密文 + 接收者规则，禁止明文。
- `tests/` — 求值自检用例（只求值不构建）。`docs/` — 主题文档（BACKUP / NETWORK / SECURITY / WORKAROUNDS）。
