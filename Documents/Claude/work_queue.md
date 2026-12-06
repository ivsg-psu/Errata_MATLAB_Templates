# Work queue: Templates   (updated 2026-12-06)
Next IDs: Q017 · S001 · W017 · D013 · T002 · B001 · L004 · R001
<!-- Kit v0.9. Read at session start by the startup hook (first ~120 lines), so keep the important parts near the top and the file under ~150 lines. Claude updates the ID ledger in the same edit that assigns an ID. -->

## Now
*What Claude is actively doing; at most two items, each with what "done" looks like.*
- 

## Next
*Ordered. Format: `W### [P1|P2|P3] Title — done when: … — links: Q/D/B IDs`*
- W010 [P1] The demo menu in detail (Sean's second task, 2026-12-06 11:43): settle how the menu works, then write section 4 of `Documents/Documentation_Templates_DemoScripts.md` — done when: Sean has tried the menu and section 4 describes it. Noted for it: in `fcn_DebugTools_menuManageSelections`, `s` is also "submit", so "Start over" with demos not yet shown first asks "Do you really want to submit this?" (same in VDClass); sent to DebugTools as W011.
- W016 [P2] When DebugTools' next release is out (it carries the fix for the release check's crash on `dependencies.json` = `[]`, D012): install it, rerun `Project_Templates\scratch\claudeRun_releaseCheckTemplates.m`, and confirm the release check accepts `DemoScripts/` and its scripts — done when: the release check runs to the end on this repo — links: D012, W009
- (W006 is in Blocked, waiting on the kit)

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix moves to Next or Bugs.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- Q014 (2026-12-06 12:10, W011): where does the DebugTools request go? A (recommended): Sean gives the DebugTools repo's path (not yet in `CLAUDE.local.md`) and approves it for read plus requests; Claude copies the file into `<DebugTools>\Documents\Claude\requests\`, which its session checks at start (DebugTools has the kit). B: Sean hands it over from `requests_out`. Default until answered: B.

### Tests to run
*T-step ranges and the design file they are in.*
- T001 (W012): try both demos from the menu; judge narration and pacing. In `Documents/Documentation_Templates_DemoScripts.md`, "Tests for the user".

## Blocked
- W011 [P2] **Waiting on DebugTools:** `C:\Users\snb10\Desktop\Claude\Project_Templates\requests_out\from_Templates_2026-12-06_c.md` (Sean, 12:09): in `fcn_DebugTools_menuManageSelections`, (1) `s` is always "submit", so a demo menu's "Start over" asks "really submit?"; (2) scripted answers so a test can drive the menu under `-batch` (no `input`, `pause`, `clc`, nor saved answers in `Data/`). Where it goes: Q014. Done when: a DebugTools release has both, and Templates' demo menu and test use them (then W010's menu section). — links: W009, W010
- W006 [P3] **Waiting on the kit** (Claude_BrennanStarterKit): two change requests, written 2026-12-06 10:57 — **still open: closed only when Sean confirms both were passed to the kit agent and fixed** (Sean, 10:55: "Do not close out this question yet… We'll close it out once I can confirm that the issue has been passed along and fixed.")
  - Request A, `C:\Users\snb10\Desktop\Claude\Project_Templates\requests_out\from_Templates_2026-12-06.md`: the kit's skills disagree on who creates `claude/` branches. `git-workflow` §3 says Claude (as D004 here); `matlab-ivsg-style` Roles and §7 and the `CLAUDE.md` template's Owner comment say the owner. The general rule is Sean's call ("Claude creates branches for now, but this is a test situation", 03:37). Done when: the kit says one thing in all places. — links: D004, Q008
  - Request B, `C:\Users\snb10\Desktop\Claude\Project_Templates\requests_out\from_Templates_2026-12-06_b.md`: skills `matlab-ivsg-style` and `repo-migration` still describe template v1.2: no `dependencies.json`, no `IVSG template release` line. Done when: both name v1.3, `dependencies.json` and the release line. — links: D002, D007 (this was W007, merged in at Sean's suggestion, 10:57)
  - Where the requests go: both stay in `requests_out`; **Sean hands them to the kit session himself** (D009, Q012: B, 11:09). Nothing written in the kit repo.

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- 

## Parked / Someday
- (none; W006 and W007, parked at 03:37, became kit change requests at 10:57: see W006 in Blocked)

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- L001 (Sean Brennan, 2026-12-06 02:32) "Claude doesn't push. Please read CLADE.md rulesets" — **closed, superseded by D003** (02:42, Q007: A: branch mode kept; Claude commits and pushes `claude/` branches). Not for the kit.
- L002 (Sean Brennan, 2026-12-06 11:28) "In the future, please do not request merges unless there's significant code work. For changes that are mostly book keeping, a commit is sufficient." → proposed layer: skill (`git-workflow` §3, branch mode) or global. Applied here now: `CLAUDE.md`, Git section.
- L003 (Sean Brennan, 2026-12-06 11:31) "Please add another rule that for clock slips, as long as the time is within 5 minutes, that is sufficient. The context behind this is that the timestamps are there so that when Jean [typo for Sean, confirmed 11:33] returns to session, it's easy to see the ordering of messages relative to workflows that are in other sessions, as well. It gives a way to quickly reference message content that has moved out of the immediate visible area." → proposed layer: global (`CLAUDE.md` "Time" and "Honesty about state": a time within 5 minutes is good enough; no slip report). Applied here now: `CLAUDE.md`, Gotchas.
- Note for Sean's debugging (not an L-item): this session moved from permission mode default to acceptEdits between 02:16 and 02:21 (`permission_requests.tsv`), so Claude's edits stopped prompting and the 02:33 `git commit` was the first prompt Sean saw; Sean set it back to Manual at 02:42.

## Done (last two weeks)
- 2026-12-06 W015 (Q015: A, D011): the demo's RepoShortName comment spells out `MATLABFLAG_TEMPLATES_FLAG_CHECK_INPUTS` and `..._FLAG_DO_DEBUG`, as VDClass did. Release check, 14:41: both text checks PASSED (FAILED before); it then stops on DebugTools' `[]` crash (D012). Demo tests rerun: all cases passed; Code Analyzer 0 messages.
- 2026-12-06 W014 (Sean, 12:50: "demo works. Very simple and clear also. Please create another few demos of same styling, but on different topics"): menu options 4-6, `script_demo_Templates_resamplePath` (even spacing along a path; the corner gap is shorter), `_smoothSignal` (moving average; RMS error 0.30 to 0.11), `_closestPoint` (closest point on each segment, the nearest, its s). Tests: `claudeRun_testDemoScriptsTemplates` all cases passed for the 6 demos and 8 menu entries; Code Analyzer 0 messages on 7 `.m` files; final pictures checked: the hidden "1.80" label in closestPoint fixed (`uistack`). Left for the session with Sean: "P4" labels on the line (findHalfway, closestPoint).
- 2026-12-06 W013 (Sean, 12:45: "a very simple example that has multiple steps and that lends itself to graphical illustration"): `DemoScripts/script_demo_Templates_findHalfway.m`, menu option 3: s at each point, half the total, the segment it falls in, the point, a check of both halves (7.0 and 7.0). Tests: `claudeRun_testDemoScriptsTemplates` all cases passed (prints nothing, one figure, reused, ends on the summary; menu entry 3 names the figure and echoes its command); Code Analyzer 0 messages. Final figures saved as `Project_Templates\scratch\<script>_final.png`. Seen in the picture, left for the debugging session with Sean: labels "P4" and "s = 9" overlap the path line.
- 2026-12-06 W012 (Sean, 12:41): the two demo scripts are exemplars of Sean's demo rules, now section 3 of `Documents/Documentation_Templates_DemoScripts.md`: one figure per demo, named with the menu option (`demoMenuChoice`, set by the menu), whose title narrates goal, setup, steps (2 s each) and summary, then waits for a key or close (5 s under `-batch`); nothing printed; after each demo the menu echoes "The previous demonstration can be run outside the menu via the following command:" and the script name until a key is pressed. Tests 12:45: `claudeRun_testDemoScriptsTemplates` all cases passed (each script prints nothing, opens one figure, reuses it on a rerun, ends on the summary; each menu entry names the figure "Demo <n>: ...", echoes its command in 4 lines, leaves no `demoMenuChoice`); Code Analyzer 0 messages on the 3 `.m` files. T001 for Sean (the look and pace).
- 2026-12-06 W009 (Sean, 11:43): `DemoScripts/` beside `Functions/` (Sean added it to ProjectFolders), two example demo scripts (`script_demo_Templates_measurePath`, `script_demo_Templates_fastMode`; the demo's three demo sections moved into them), a demo menu like VDClass's (one EDIT HERE `demoList`, `fcn_DebugTools_menuManageSelections`, skipped under `-batch`), `.gitignore` for `Data/answersSoFar_*.mat`, notes in `Documents/Documentation_Templates_DemoScripts.md` (menu section waits for W010) and one README "Directories" line. Tests: `Project_Templates\scratch\claudeRun_testDemoScriptsTemplates.m`, separate hidden MATLAB: demo ran, DemoScripts on the path, every menu entry's exact text ran (demos marked shown, results in the base workspace, s cleared, q quit), figures 1 and 2; Code Analyzer 0 messages on the 3 `.m` files. Not tested: the menu typed at by a person (`input()` cannot run under `-batch`).
- 2026-12-06 W007: merged into W006 (Sean, 10:57: "Suggest just for clarity that we just merge these two W items"); its kit request is W006's request B. Not fixed yet: tracked under W006.
- 2026-12-06 W008 (Q010: A, D007): `function v1.0` line in the example function, `IVSG template release: v1.3` line in the demo header, two-level versions and the v1.3 file-version table in README. Tests 03:30: `script_test_fcn_Templates_calculatePathLength` ran to the end (DEMO, TEST, FAST cases); Code Analyzer 0 messages on both changed `.m` files.
- 2026-12-06 W004: CLAUDE.md filled in, merged ad03723 (PR #8); Never open: none (D005).
- 2026-12-06 W005 (Q004: A, 02:48): first run of the demo from an empty `Utilities` PASSED (02:49, `Project_Templates\scratch\claudeRun_firstRunTemplates.m`, separate hidden MATLAB, 7 s): the committed `Installer/` copy downloaded DebugTools_2026_12_05 (installedFrom.txt written), the demo ran to the end, `fcn_DebugTools_cleanPath` on the path; the installer's copy-itself-into-`Installer/` step left the file unchanged, so the committed copy matches the release byte for byte. Temp copy removed.
- 2026-12-06 W001, W002, W003: bootstrap v1.3 (D002) committed and pushed on `claude/2026-12-06-template-v1.3` (D003), commit fcc289f; Sean merged it to main 9d2e4dc (PR #5) at 02:45. `Done:` lines added to both DebugTools request files. Tests: `Project_Templates\scratch\claudeRun_testBootstrapV13.m` ALL TESTS PASSED (10 cases, 02:28); Code Analyzer 0 messages; `claudeRun_demoTemplates.m` demo ran to the end (02:32) with DebugTools_2026_12_05 already installed, `fcn_DebugTools_cleanPath` found and called. `Installer/` copy refreshed by Sean (DebugTools_2026_12_05). Request files: `Done:` waits for Sean's merge.
- 2026-12-06 Project set up from Claude_BrennanStarterKit (core, matlab).
