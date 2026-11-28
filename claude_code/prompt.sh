#-----------------------------------
# 1. clean all local git worktree
#-----------------------------------

Remove all local git worktrees of these repos under ~/ : <repo1>, <repo2>, ...
(match by `git worktree list`, not by directory name — include nested ones
such as <repo>/.claude/worktrees/*).

Before removing, audit each worktree and check:
1. uncommitted changes to tracked files
2. untracked files that exist on no branch
3. commits not pushed to any remote
4. git-ignored files that are not build cruft (secrets, local DBs, run outputs)
   — compare with the main checkout's copy; a symlink or an identical/older
   subset is safe to delete

Rules:
- Clean worktrees: remove right away with `git worktree remove` (no --force),
  then `git worktree prune`.
- Worktrees with (1) or (2): do NOT remove. Finish all the others first, then
  list them together with what would be lost and ask me once.
- Unpushed commits (3) do not block removal, since the branch keeps them —
  but list those branches in the report.
- Keep all local branches. Never delete a branch.
- Do not touch the main checkout or anything a symlink points to.

Report at the end: what was removed, what was kept and why, which ignored
files were deleted along with the worktrees, and which branches still hold
unpushed commits.

