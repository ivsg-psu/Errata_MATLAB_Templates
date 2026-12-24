# Handoff — 2026-12-24 15:16 ET
Was doing: the mailbox. Three requests taken: AStar W015 and Greedy W007 (one fault, W054: test case 20017 fails when drawing is slow) and Dijkstra W008 (W055: test case 20018 fails in a short default figure). Both cases of `Functions/script_test_fcn_Templates_demoPanels.m` are repaired and tested, not merged or released. The player itself is unchanged.
Files touched (uncommitted): none after this commit. The branch `claude/2026-12-24-records` holds the README naming rule (W052), the two test repairs and records.
Running now: nothing.
Next step: apply Sean's answers to Q082 (release now or with the next code change) and Q083 (more room for a title in short figures). For a release: README "Release notes" and "Updating an existing repo" (copy the newer script_test_fcn_Templates_demoPanels.m), the demo's release line and history, the family names (W052), then the release check.
Open questions: Q082, Q083.
Waiting on the user: Q082, Q083.
Waiting on other repos: the kit, REQ_Templates_W053, Taken as its W114. Receipts owed Done at the next release: VDClass W060, AStar W015, Greedy W007, Dijkstra W008.
Idea, not sent: a kit hook that refuses a commit on `main` (L012), since GitHub Desktop and Claude share this checkout.
Gotchas found this session: MATLAB's default figure size is not the same in every hidden run on this PC (1394 x 840 here, 703 x 423 in Dijkstra's report; why is not known), so a test that depends on size opens its figure by FigureTag, never by number. From before: compare the mailbox with the receipts before saying all are answered; place axes only while they hold no color bar.
Not checked: Dijkstra's remark that DebugTools' release check prints no count of failed test sections (then a failed section is easy to miss, here too). The color bar fixes on screen, and a resize by dragging while a demo with a color bar plays. The cloud-folder warning on a real OneDrive folder or a Mac. Why a navigator step takes up to twice as long for a while at about steps 120-240 (it recovers).
Commit message ready: none pending (all committed).
Context not carried over: none.
