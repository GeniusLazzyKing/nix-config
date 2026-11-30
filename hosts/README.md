# 主机清单

| 主机 | 架构                          | 角色    | 特殊项                       |
| ---- | ----------------------------- | ------- | ---------------------------- |
| t430 | x86_64-linux                  | desktop | niri + Noctalia；Intel CPU   |
| mac  | aarch64-darwin / x86_64-darwin | desktop | nix-darwin；架构写在 `outputs/darwin/src/mac.nix` |

新增机器：

### NixOS

1. 在 `../outputs/x86_64-linux/src/` 加 `<name>.nix`（参照 `t430.nix`；自动加载，无需登记）
2. 建 `hosts/<name>/` 目录（平铺：`default.nix` 装配入口 + `hardware-configuration.nix` + 按关注点一文件）
3. 建 `../home/hosts/linux/<name>.nix` 用户层入口（桌面 imports `../../linux/gui.nix`，服务器 imports `../../linux/core.nix`）
4. 在上表登记一行

### macOS（nix-darwin）

1. 在 `../outputs/darwin/src/` 加 `<name>.nix`（参照 `mac.nix`；`system` 写 `aarch64-darwin` 或 `x86_64-darwin`）
2. 建 `hosts/<name>/` 目录（`default.nix` 用 `mylib.scanPaths ./.` 自动加载）
3. 建 `../home/hosts/darwin/<name>.nix` 用户层入口（`base/home.nix` + `base/core` + `base/tui`，并设 `home.homeDirectory`）
4. 在上表登记一行
