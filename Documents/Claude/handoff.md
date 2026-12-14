# Handoff — 2026-12-14 12:56
Was doing: W029 (VertexSkeleton's request W028, bootstrap v1.5). Both fixes are written in `script_demo_Templates.m`: the folder check runs before the install (new `fcn_INTERNAL_checkWorkingPath`; an error for a minus sign in the repo's own folder name, warnings otherwise), warnings wait for a key only outside -batch (new `fcn_INTERNAL_waitForKey`), and a Utilities/DebugTools_* folder is used only if it holds the installer. Version lines: bootstrap v1.5, main demo v1.6, release line v1.5; history entry "(in progress)".
Files touched (uncommitted): script_demo_Templates.m (NOT TESTED, no MATLAB run yet), Documents/Claude/work_queue.md, decisions.md, this handoff. Branch `claude/2026-12-12-records` (from ce829c3; one local records commit 6d8ed48 on it).
Running now: nothing. Paused 12:56 PM: waits on DebugTools' release (Sean 12:55 PM, D020).
Next step: read DebugTools' release notes. If its installer then works in a folder with a minus sign, soften the new minus-sign error to a warning. Then tests (`claudeRun_testBootstrapV15`, to write), demo, first run, release check; README release notes (v1.5, in progress) and file table; commit, push, merge request, receipt to VertexSkeleton.
Open questions: none
Waiting on the user: nothing. Waiting on other repos: DebugTools' release.
Gotchas found this session: each demo run installs the newest DebugTools and the installer rewrites `Installer/fcn_DebugTools_autoInstallRepos.m` (commit it plainly). Claude's temp copies avoid minus signs on purpose (`claudeRun_firstRunTemplates` asserts it), so the minus-sign test needs its own runner.
Commit message ready: none pending. Files not to commit: `CLAUDE.local.md` (git-ignored).
Context not carried over: none
