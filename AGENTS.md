# After Yashan development

Run `git status -sb` and `git worktree list` before editing. Preserve unrelated changes.

- Use `mod/dayangguo` on `maintenance/1.5` for fixes to the current build.
- Use `mod/dayangguo_next` on `develop` for new features and next-version work.
- Keep both branches checked out in their assigned folders. Bring applicable fixes forward
  with `git cherry-pick <fix-commit>` on develop. Keep feature work out of maintenance.

Both worktrees share the repository in `Documents/GitHub/dayangguo`. Keep that clone in place.
Its main branch has a publishing layout with the mod under `dayangguo/` alongside README and banners.
These working branches have the playable files at the root. For a release, export the selected
commit with LFS assets materialized into the publishing layout. Preserve README and banners.
Exclude Git metadata, agent instructions and local tools from Workshop packages.
Push or publish only when requested.

Keep Git LFS enabled for terrain textures. Reserve `mod/dayangguo_dev` for docs, promo assets
and an independent hydro_lab repository. Never put a playable checkout there.
Enable only one mod copy at a time in the launcher.

## Player-facing conditions

- Keep implementation guards such as template availability in hidden_trigger within the original condition. Keep the check active. Give the player a clear reason for any actionable blocker.
- Vanilla tooltips cannot explain internal variables, saved scopes, counters or phase numbers reliably. Wrap the complete logical requirement in custom_tooltip with matching English and Simplified Chinese text. Include the actual goal or threshold.
- Inspect nested scripted triggers and journal invalidation criteria as well as activation, completion, decisions and buttons. An outcome with hidden flags can still expose its conditions. A GUI visibility check without generated tooltip text needs no wrapper.
- Preserve grouping and scope. In Victoria 3 1.15, NOT with several siblings acts as NOR. Use NAND or NOT with an explicit AND to negate a conjunction.
- Check enabled and blocked states, generated tooltips and both languages. Keep debug-only engine annotations separate from player text.
