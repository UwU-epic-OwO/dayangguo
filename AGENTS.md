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
