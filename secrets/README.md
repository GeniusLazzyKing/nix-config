# 密钥管理

关于网站和应用的密码，详见 `../home/base/tui/password-store`（尚未迁移，见下方 TODO）。

我的密钥通过 agenix 加密，存放在独立的私有 GitHub 仓库
`GeniusLazzyKing/secrets` 中，并作为 flake input `mysecrets` 引入本仓库。

加密使用各主机的公钥（`/etc/ssh/ssh_host_ed25519_key.pub`），因此密钥只能在
我配置好的主机上解密。主机密钥由 OpenSSH 在每台主机本地无密码生成，仅 root
可读，永不离开本机。

这样，密钥在传输和写入 `/nix/store` 时都保持加密；只有最终使用时才解密。
把密文放在独立私有仓库，进一步缩小了暴露面。

本目录包含本 `README.md` 与 `Justfile`。真正做解密的 Nix 模块在
`modules/nixos/secrets.nix` 与 `modules/darwin/secrets.nix`（不是 `secrets/` 下，
因为本仓库的模块目录约定如此）。

## 两种流程，以及文件应归属哪一种

agenix 用于存放**几乎不变、且由 Nix 模块或服务从解密路径读取**的密钥。
`flake.lock` 锁定了 `mysecrets`，因此 agenix 密钥是冻结版本：每次编辑都要
更新 lock，并在所有读取该密钥的主机上重新构建、切换。

其他所有内容属于同步的 dotfile：Nix 不读、经常变、或会被工具重写（只是里面
恰好有几个密钥）。私有仓库以 age 密文把它们放在 `dotfiles/` 下，在 Nix 之外
手动同步，没有 `agenix-rules.nix` 条目，也不需要更新 lock。

## 哪些密钥用于加密 Secret

每个密钥都可以被桌面端和离线 `recovery_key` 解密（恢复密钥尚未生成，见 TODO）。
接收者集合的规则是 `desktop_keys ++ <需要它的主机>`。

当前只有一台桌面机（T430），所以 `desktop_keys` 暂时就是 T430 的 host key。

## 解密后的文件权限

`modules/nixos/secrets.nix` 里目前内联设置权限，约定三种预设：

| 预设 | 权限 / 属主 | 用途 |
| :--- | :--- | :--- |
| `noaccess` | `0000 root` | 没有任何程序直接读取 |
| `high_security` | `0500 root` | 仅 root 使用（服务、激活脚本） |
| `user_readable` | `0500 <user>` | Home Manager 模块或用户读取 |

密钥由 `modules.secrets.<group>.enable` 控制，因此只存在于所属分组的主机上；
使用它的模块也必须位于同一个开关之下。

用 `environment.etc` 把密钥放到 `/etc/agenix/` 有陷阱：设 `mode` 会让
`environment.etc` 复制而非软链接，且不同时设 `user` 时副本归 root。为了让用户
能读而放宽 mode，会让所有本地账户都能读。务必同时设 `user` 与 `mode`。
`nix-darwin` 的 `environment.etc` 忽略这两者，因此 darwin 侧应直接用 agenix 的
`path = "/etc/agenix/<name>"`。

## 与参考仓库的一处关键差异：identity 需要先转换

本机的 `age 1.3.2` **不接受 OpenSSH 私钥直接作为 identity**（实测报
`no identity matched any of the recipients`）。因此在 activation 里先用
`ssh-to-age` 把 host key 转成 age identity，再交给 agenix：

```nix
age.identityPaths = [ "/run/agenix-identity/host.txt" ];

system.activationScripts.agenixIdentity = {
  text = ''
    install -d -m 0700 /run/agenix-identity
    ${pkgs.ssh-to-age}/bin/ssh-to-age -private-key -i /etc/ssh/ssh_host_ed25519_key \
      > /run/agenix-identity/host.txt
    chmod 600 /run/agenix-identity/host.txt
  '';
};

system.activationScripts.agenixInstall.deps = [ "agenixIdentity" ];
```

转换结果只落 `/run`，不进 store、不进 git。新增主机时，收件人仍用 SSH 公钥
（经 `ssh-to-age` 转换后）加密，解密端由上面这段自动转换。

## 添加或更新密钥

`.age` 文件与 `agenix-rules.nix` 位于私有 `secrets` 仓库。本目录的 `Justfile`
把 working-directory 设为本地检出的 `~/codes/nix-secrets`（可用 `SECRETS_DIR` 覆盖），
所以要从本仓库根目录调用：

```bash
just -f secrets/Justfile replace deepseek-api-key.age < plaintext
```

> `Justfile` 里的命令参数是按 agenix 0.18 的用法写的，首次使用请核一遍
> `agenix --help`；我还没有在这台机器上实跑过 `replace`/`edit`/`rekey`。

规则键名相对 `agenix-rules.nix`，且不得以 `./` 开头（agenix 0.18+）。

1. 在私有仓库编辑 `agenix-rules.nix`，为新文件加一条 `"xxx.age".publicKeys = ...;`。
2. 从本仓库根运行 `replace`（先删再加密，不需要 sudo）；局部修改用 `edit`
   （需要 sudo，因为它先用 host key 解密当前值）。
3. 推送后在本仓库运行 `just upp mysecrets`，否则 `flake.lock` 仍指向旧 revision。

## 部署

```nix
# flake.nix
agenix = {
  url = "github:ryantm/agenix/0.18.0";
  inputs.nixpkgs.follows = "nixpkgs";
  inputs.darwin.follows = "nix-darwin";
  inputs.home-manager.follows = "home-manager";
};

mysecrets = {
  url = "git+ssh://git@github.com/GeniusLazzyKing/secrets.git?ref=main&shallow=1";
  flake = false;
};
```

模块见 `modules/nixos/secrets.nix`（当前声明了 `deepseek-api-key`）与
`modules/darwin/secrets.nix`（默认关闭，等 macOS host key 确认后再开）。

## 添加新主机

1. 在新主机 `cat /etc/ssh/ssh_host_ed25519_key.pub`（不存在则 `sudo ssh-keygen -A`）。
2. 在已配置的主机上把它加入 `agenix-rules.nix`，运行 `just -f secrets/Justfile rekey`，
   提交并推送私有仓库。
3. 在本仓库 `just upp mysecrets` 更新 lock。
4. 新主机 clone 本仓库并 `nixos-rebuild switch`，密钥会自动解密。

## 故障排查

- NixOS：`journalctl -b | grep -5 agenix`。
- macOS：`tail -n 100 /Library/Logs/org.nixos.activate-agenix.stderr.log`。
- 常见错误：
  - `no identity matched any of the recipients` → identity 没转换，或收件人里没有
    这台主机的公钥。
  - `Activation script snippet 'agenixInstall' failed (1)` → 同上，看上一行的 age 报错。

## TODO

- [ ] 生成离线 `recovery_key`（`ssh-keygen -t ed25519 -a 256 -C "recovery"`），
      私钥存密码管理器/U 盘，公钥加入 `agenix-rules.nix` 的 `desktop_keys`。
- [ ] Mac 唤醒后取 host pubkey、加入规则、`rekey`，再开 `modules/darwin/secrets.nix`。
- [ ] `password-store` 目录尚未迁移。
- [ ] `deepseek-api-key` 目前是临时 key，流程验证完后应换成正式 key 并删旧 key。
