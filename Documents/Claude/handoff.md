# Handoff — 2026-12-12 (early morning)
Was doing: three requests built and tested on `claude/2026-12-11-records`: W026 (kit W079, plot check without `gcf`, test script v1.2), W027 (DebugTools W052, bootstrap v1.4), W028 (VDClass W103, README "Making a release"). With the release prep of W025 they make the first GitHub release, now named Templates_2026_12_12 (template v1.4, main demo v1.5).
Files touched (uncommitted): none after the last commit
Running now: nothing
Next step: apply Sean's answers to Q021 (how much the path clean-up says) and Q022 (where release notes live), rerun `claudeRun_testBootstrapV14`, push, post one merge request (this is code work, L008), then the release notes. After the release: `Done:` lines in the three receipts (kit W079, DebugTools W052, VDClass W103).
Open questions: Q021, Q022 (work queue, "Waiting on the user")
Waiting on the user: Q021, Q022, then the merge and the release. Waiting on other repos: nothing.
Gotchas found this session: each demo run installs the newest DebugTools and the installer rewrites `Installer/fcn_DebugTools_autoInstallRepos.m` (commit it plainly). If the release is made on another day, its name changes in README, the demo's history and the DemoScripts design file.
Commit message ready: none pending. Files not to commit: `CLAUDE.local.md` (git-ignored).
Context not carried over: none
