# home/base/tui/agents/packages.nix — agent CLIs
{
  pkgs,
  llm-agents,
  ...
}:
let
  agentPackages = llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
  # llm-agents.nix still exposes OpenCode V2 as `opencode2` so it can coexist
  # with the v1 package. Re-expose its binary under the normal command name.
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

    # Docs lookup CLI behind the find-docs skill (agents/skills/find-docs). The skill's flags are
    # written against this package, not against upstream's npx instructions.
    pkgs.ctx7
  ];

  # nix store is read-only; the built-in updater can never succeed there
  home.sessionVariables = {
    OPENCODE_DISABLE_AUTOUPDATE = "1";
  };
}