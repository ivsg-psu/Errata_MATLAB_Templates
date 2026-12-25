# Handoff — 2026-12-24 19:11 ET
Was doing: nothing in progress. Three requests were taken and their repairs are done and tested on the branch, not merged or released: W054 (AStar W015, Greedy W007: test case 20017 failed when drawing was slow) and W055 (Dijkstra W008: test case 20018 failed in a short default figure; the player now also leaves room for a plot's own title in short figures, Q083 A).
Files touched (uncommitted): none after this commit. The branch `claude/2026-12-24-records` holds the README naming rule (W052), `fcn_Templates_demoPanels.m` and its test script (W054, W055), and records. No merge request: Sean chose to release them with the next code change (D039).
Running now: nothing.
Next step: at the next start, look at the mailbox lines of the start-up text. At the next code change, continue on this branch, then prepare the release: README "Release notes" and "Updating an existing repo" (copy the newer fcn_Templates_demoPanels.m with its test script; the family names, W052), the demo's release line and history, the release check; then Done on the four receipts below.
Open questions: none.
Waiting on the user: nothing.
Waiting on other repos: the kit, REQ_Templates_W053, Taken as its W114. Receipts owed Done at the next release: VDClass W060, AStar W015, Greedy W007, Dijkstra W008.
Idea, not sent: a kit hook that refuses a commit on `main` (L012), since GitHub Desktop and Claude share this checkout.
Gotchas found this session: MATLAB's default figure size is not the same in every hidden run on this PC (1394 x 840 here, 703 x 423 in Dijkstra's report; why is not known), so a test that depends on size opens its figure by FigureTag, or sets the size itself. From before: compare the mailbox with the receipts before saying all are answered; place axes only while they hold no color bar.
Not checked: the title's new room on screen (hidden runs only). Dijkstra's remark that DebugTools' release check prints no count of failed test sections (then a failed section is easy to miss, here too). The color bar fixes on screen, and a resize by dragging while a demo with a color bar plays. The cloud-folder warning on a real OneDrive folder or a Mac. Why a navigator step takes up to twice as long for a while at about steps 120-240 (it recovers).
Commit message ready: none pending (all committed).
Context not carried over: none.
