# home/base/core/git.nix —— git 本体配置(三端通用,自举必需)
#
# 为什么放 core 而不是 tui:
#   clone 这个仓库本身就要用 git —— 它是自举依赖,不能算"可选增强"
{ config, lib, myvars, pkgs, ... }:
{
  # ── 迁移保镖 ─────────────────────────────────────────────────
  # git 读配置时, ~/.gitconfig 的优先级高于 ~/.config/git/config。
  # 也就是说: 只要 ~/.gitconfig 还在, programs.git 生成的那份就永远不生效,
  # 而且不报任何错 —— 典型的"静默失效"。
  #
  # entryAfter [ "writeBoundary" ]: 等 HM 把文件都落盘之后再动, 避免顺序竞争
  # run:                           HM 的包装函数, 支持 --dry-run(只打印不执行)
  # $VERBOSE_ARG:                  用户开 verbose 时才展开成 -v
  home.activation.backupExistingGitconfig =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      if [[ -e ~/.gitconfig ]]; then
        run mv $VERBOSE_ARG ~/.gitconfig ~/.gitconfig.bak
      fi
    '';

  programs.git = {
    enable = true;  # 装 git, 并生成 ~/.config/git/config

    # settings 里的点号路径 = git config 的 section.key
    settings = {
      # ── 提交身份 ───────────────────────────────────────────
      user.name = myvars.username;
      user.email = myvars.useremail;
      # ↑ noreply 邮箱: 提交记录公开, 但不暴露真实邮箱
      #   ⚠️ githubUser 必须是 GitHub 用户名; user.name 仍用 Linux 用户名

      # ── 日常默认行为 ───────────────────────────────────────
      init.defaultBranch = "main";   # git init 的默认分支名
      push.autoSetupRemote = true;   # 首次 push 自动 -u, 不用手动设 upstream
      pull.rebase = true;            # pull 用 rebase 而非 merge, 保持线性历史
      log.date = "iso";              # 日期格式: 2026-11-30 21:36:25 +0800
      core.autocrlf = "input";       # 提交时 CRLF→LF, 检出不动(配 .gitattributes)

      # ── URL 重写 ──────────────────────────────────────────
      # 把 https://github.com/<你> 自动换成 ssh://git@github.com/<你>
      # 目的: 永远不会手滑在 https 地址上 push(那需要 PAT)
      # 副作用: 只匹配你自己的命名空间, clone 别人的仓库不受影响
      url."ssh://git@github.com/${myvars.githubUser}".insteadOf =
        "https://github.com/${myvars.githubUser}";

      # ── 别名 ──────────────────────────────────────────────
      alias = {
        st      = "status -sb";                              # 简洁状态
        co      = "checkout";                                # git co <分支>
        br      = "branch -vv";                              # 本地分支 + upstream
        lg      = "log --graph --oneline --decorate --all";  # 全分支图形历史
        cm      = "commit -m";                               # git cm "消息"
        ca      = "commit -am";                              # 跳过 add,提交已跟踪文件
        dc      = "diff --cached";                           # 看暂存区
        amend   = "commit --amend -m";                       # git amend "新消息"
        unstage = "reset HEAD --";                           # git unstage <文件>
        last    = "log -1 --stat";                           # 上次提交改了啥
      };
    };
  };
}
