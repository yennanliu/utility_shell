#-----------------------------------
# 1. clean all local git worktree V1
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


#-----------------------------------
# 1. clean all local git worktree V2
#-----------------------------------

已存成使用者層級的 skill,任何專案都能用:/Users/jliu/.claude/skills/clean-worktrees/SKILL.md

用法:

/clean-worktrees repo_1 repo_2
/clean-worktrees            # 不帶參數 = 目前所在的 repo

它照這次的流程跑:先逐一檢查,乾淨的直接移除,有未 commit 或未追蹤檔案的留到最後一次問你,本地分支一律保留。我另外補了幾條這次實際遇到的情況:

- repo 名稱打不準時找最接近的(像 skill-factory → skill-factory-1),並在報告裡說明。
- 名稱前綴相同但其實是獨立 repo 的目錄(像 xxx)不動,只在報告裡提。
- 上鎖的 worktree 不移除。
- 比對 secrets 檔只看 hash 和行數,不印內容。

新的 skill 可能要開新的 session 才會出現在 / 清單裡。我還沒實際跑過這個指令,第一次用時留意一下它的行為是否符合預期。

#-----------------------------------
# 2. avoid memory exceed
#-----------------------------------


想預防的話，可以在 ~/.claude/CLAUDE.md 加一條規則，每個 repo 的 session 都會讀到。這個檔案你目前沒有，內容可以是：

## Auto-memory
- MEMORY.md 每則一行、150 字以內，只寫主題與重點；PR 狀態、revision、進度細節寫在主題檔。
- 更新既有主題時改寫那一行，不要一直往後加。
- 索引超過 20KB 時，先合併已結案的舊條目再新增。
