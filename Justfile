# Justfile — 常用操作（just --list 查看全部）
# 约定同 ryan4yin/nix-config：入口统一走 just，别记一长串 nix 命令

set shell := ["bash", "-c"]

default:
    @just --list

# 求值自检：只算 drvPath，不构建不切换
test:
    nix eval .#nixosConfigurations.t430.config.system.build.toplevel.drvPath --raw

# 只求值指定机器
eval-host host:
    nix eval .#nixosConfigurations.{{host}}.config.system.build.toplevel.drvPath --raw

# macOS:求值自检（只算 drvPath，不构建不切换）
eval-darwin host:
    nix eval .#darwinConfigurations.{{host}}.config.system.build.toplevel.drvPath --raw

# macOS:重建并切换本机
darwin-switch:
    sudo darwin-rebuild switch --flake .#mac

# macOS:只构建不切换
darwin-build:
    darwin-rebuild build --flake .#mac

# 只构建不切换
build-host host:
    nixos-rebuild build --flake .#{{host}}

# 重建并切换本机
switch:
    sudo nixos-rebuild switch --flake .#$(hostname)

# 只构建本机
build:
    nixos-rebuild build --flake .#$(hostname)

# 格式化全部 nix 文件（nix fmt 无参会等 stdin，所以显式给文件）
fmt:
    find . -name '*.nix' -not -path './.git/*' -print0 | xargs -0 nixfmt

# 只检查不修改（提交前/CI 用）
fmt-check:
    find . -name '*.nix' -not -path './.git/*' -print0 | xargs -0 nixfmt --check

# 更新 flake.lock
update:
    nix flake update

# 垃圾回收
gc:
    sudo nix-collect-garbage -d

# 开发 shell（nixfmt 等）
shell:
    nix develop
