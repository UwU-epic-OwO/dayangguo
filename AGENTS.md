# After Yashan development

## Choose the checkout before editing

Run `git worktree list`, `git status -sb` and `git branch --show-current` in the target checkout. Preserve unrelated changes. Paths below are relative to Documents/Paradox Interactive/Victoria 3.

- Default to `mod/dayangguo` on `main` for stable fixes, improvements and release candidates.
- Use `mod/dayangguo_next` on `develop` for unfinished features and the next version.
- Both roots contain `.metadata/metadata.json` and `common/`. Enable only the intended copy in the launcher.
- Keep the shared repository in Documents/GitHub/dayangguo. Its detached checkout is the archived v1.5-pre-layout snapshot. Always edit and push from the assigned playable worktree.
- Reserve `mod/dayangguo_dev` for local documentation, artwork, promo material and the independent hydro_lab repository.

## Integrate and verify

Keep only main and develop long lived unless the owner approves another branch. Bring applicable fixes forward with `git cherry-pick -x <fix-commit>` on develop. Review conflicts against newer scripts. Respect features deliberately kept on main, including the 1.5 subject rework, until the owner requests integration. Review the full diff before promoting next-version features.

Run `git lfs pull` and check both terrain files show stars in `git lfs ls-files`. Test the changed checkout in Victoria 3, confirm its path in the log and advance the game. Check errors and localization in both supported languages for UI changes. Verify the branch and staged diff again before committing.

## Publishing

Keep README, music credits, banners and existing main image URLs intact. Both branches use the playable root layout. Preserve .metadata and materialized LFS assets. Exclude Git files, README, AGENTS.md, banners and local tools from any Workshop staging copy. Push to GitHub only when requested. Publishing to Steam requires separate explicit permission.

## Player-facing conditions

- Keep implementation guards such as template availability in hidden_trigger within the original condition. Keep the check active. Give the player a clear reason for any actionable blocker.
- Vanilla tooltips cannot explain internal variables, saved scopes, counters or phase numbers reliably. Wrap the complete logical requirement in custom_tooltip with matching English and Simplified Chinese text. Include the actual goal or threshold.
- Inspect nested scripted triggers and journal invalidation criteria as well as activation, completion, decisions and buttons. An outcome with hidden flags can still expose its conditions. A GUI visibility check without generated tooltip text needs no wrapper.
- Preserve grouping and scope. In Victoria 3 1.15, NOT with several siblings acts as NOR. Use NAND or NOT with an explicit AND to negate a conjunction.
- Check enabled and blocked states, generated tooltips and both languages. Keep debug-only engine annotations separate from player text.
