{
  config,
  lib,
  ...
}:
let
  # Skills kept in this repository (agents/skills/<name>) are linked out-of-store,
  # so an edit reaches the next agent session without a switch; adding or
  # removing one still needs a switch.
  local = ../../../../agents/skills;
  checkout = "${config.home.homeDirectory}/nix-config/agents/skills";
  localNames = lib.attrNames (
    lib.filterAttrs (name: type: type == "directory") (builtins.readDir local)
  );
in
{
  # ~/.agents/skills is the cross-tool Agent Skills scope.
  home.file = lib.listToAttrs (
    map (
      name:
      lib.nameValuePair ".agents/skills/${name}" {
        source = config.lib.file.mkOutOfStoreSymlink "${checkout}/${name}";
      }
    ) localNames
  );
}