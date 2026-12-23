# Handoff — 2026-12-23 04:34 ET
Was doing: W048, template v1.8 (bootstrap v1.8), with W050 and the DebugTools rule (D036): built, all tests passed, waiting for Sean's merge (MRG004) and release Templates_2026_12_23.
Files touched (uncommitted): none; all on `claude/2026-12-22-records`.
Running now: nothing.
Next step: after Sean's merge and release, check the release on GitHub against this branch and close W048.
Open questions: none.
Waiting on the user: the merge (MRG004) and the release Templates_2026_12_23; a review of 2 scratch files in `delete_ready.txt`.
Waiting on other repos: nothing (W037, W039, W047 and W049 are Done and closed).
Not on `main` yet (branch `claude/2026-12-22-records`): the DebugTools rule (D036) in README.md and the Dependencies document; test case 90004 (W050); bootstrap v1.8 (W048); the installer from DebugTools_2026_12_23.
Gotchas found this session: reading an axes' Toolbar after `cla(ax,'reset')` leaves a toolbar behind each time, so steps get slower and slower (test case 90004; time long runs, not only first frames). A hidden figure is not laid out again when it is resized. A figure made by number has this PC's default size (1394 x 840), not a demo's 760 x 720.
Not checked: the cloud-folder warning on a real OneDrive folder or a Mac (made-up paths only).
Commit message ready: none pending (all committed).
Context not carried over: none.
