# home/base/tui/agents/packages.nix — opencode（来自 llm-agents.nix）与 Antigravity CLI
{
  pkgs,
  inputs,
  ...
}:
let
  system = pkgs.stdenv.hostPlatform.system;
  agentPackages = inputs.llm-agents.packages.${system};
  # llm-agents.nix 仍把它暴露为 opencode2（与 v1 共存），这里重新暴露成 opencode
  opencode = pkgs.linkFarm "opencode" [
    {
      name = "bin/opencode";
      path = "${agentPackages.opencode2}/bin/opencode2";
    }
  ];
in
{
  home.packages = [
    opencode
    # Antigravity CLI（命令名 agy）；来自钉住的 nixpkgs，store 只读，自更新写不进去
    pkgs.antigravity-cli
  ];

  # nix store 只读，自更新必然失败，直接关掉
  home.sessionVariables = {
    OPENCODE_DISABLE_AUTOUPDATE = "1";
  };
}
