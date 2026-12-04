# home/base/core/fish/default.nix — fish 个人配置(三端通用;文件原样链接,不改行为)
# fish 程序本体由上级 ../default.nix 安装
# 注:fish_variables 是 fish 的状态文件(universal variables),故意不管理
{ ... }:

{
  xdg.configFile = {
    "fish/config.fish".source = ./config.fish;
    "fish/starship.toml".source = ./starship.toml;
    "fish/conf.d/01-environment.fish".source = ./conf.d/01-environment.fish;
    "fish/conf.d/02-aliases.fish".source = ./conf.d/02-aliases.fish;
    "fish/conf.d/03-colors.fish".source = ./conf.d/03-colors.fish;
    "fish/conf.d/04-starship.fish".source = ./conf.d/04-starship.fish;
    "fish/conf.d/05-fzf.fish".source = ./conf.d/05-fzf.fish;
    "fish/conf.d/07-agent-env.fish".source = ./conf.d/07-agent-env.fish;
  };
}
