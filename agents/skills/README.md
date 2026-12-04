# Global skills

Agent Skills shared by every agent on this machine, deployed into `~/.agents/skills/<name>` by
[`skills.nix`](../../home/base/tui/agents/skills.nix).

Vendored from [ryan4yin/nix-config](https://github.com/ryan4yin/nix-config) `agents/skills`. They are
linked out-of-store, so an edit applies on the next agent session; adding or removing one needs a
switch. Upstream skill inputs (`mattpocock-skills`, `i-have-adhd`, `humanizer`, `ponytail`) are not
wired yet; adding one means pinning it as a flake input and extending `skills.nix`.

## Skills in this directory

- `git-delivery` - commit messages, PR/MR and issue text, review replies, cleanup after merge,
  following the target repository's conventions.
- `find-docs` - look up current library, framework, CLI, or cloud docs and examples with `ctx7`.
- `review-comments-and-docs` - review documentation, inline comments, and API contracts for accuracy,
  reader context, scope, and duplication.

`find-docs` calls the `ctx7` from nixpkgs; re-check `ctx7 --help` after a nixpkgs bump, flags drift
between versions.