# home/base/tui/agents/packages.nix — agent CLIs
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
    # Agents
    opencode

    # find-docs 技能查文档用的 CLI；技能里的参数按 nixpkgs 这个包写，不是上游的 npx
    pkgs.ctx7
  ];

  # nix store 只读，自更新必然失败，直接关掉
  home.sessionVariables = {
    OPENCODE_DISABLE_AUTOUPDATE = "1";
  };
}