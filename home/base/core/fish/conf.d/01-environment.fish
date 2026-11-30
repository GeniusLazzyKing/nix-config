set -gx STARSHIP_CONFIG ~/.config/fish/starship.toml

# GUI 方式启动的终端(点 Dock / 访达)只继承 launchd 的最小 PATH，
# 这里把自己 profile 里的目录补进 PATH，git / nvim / starship 之类才不会找不到。
# $USER 让三台机器共用同一份配置，不用写死用户名。
fish_add_path --global --move-to-front \
    ~/.nix-profile/bin \
    /etc/profiles/per-user/$USER/bin \
    /nix/var/nix/profiles/default/bin
