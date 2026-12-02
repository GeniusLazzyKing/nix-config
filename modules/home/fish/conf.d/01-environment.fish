set -gx STARSHIP_CONFIG ~/.config/fish/starship.toml

# GUI 方式启动的终端(点 Dock / 访达)只继承 launchd 的最小 PATH，
# 这里把自己 profile 里的目录补进 PATH，git / nvim / starship / fzf 才不会找不到。
# 直接用 set 拼：fish_add_path 的选项名各版本不一样(fish 4.x 用 --move)，set 不会变。
set -gx PATH \
    ~/.nix-profile/bin \
    /etc/profiles/per-user/$USER/bin \
    /run/current-system/sw/bin \
    /nix/var/nix/profiles/default/bin \
    $PATH
