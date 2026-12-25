# Work queue: Templates   (updated 2026-12-24)
Next IDs: Q084 · S001 · W062 · D041 · T008 · B002 · L013 · R001
<!-- Kit v0.9. Read at session start by the startup hook (first ~120 lines), so keep the important parts near the top and the file under ~150 lines. Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
- **G1 Every IVSG MATLAB repo can copy a current, working template from here (bootstrap, demo menu and demos, function and test templates), with as few dependencies as possible.** Done when: the latest Templates release passes its own tests and other repos move to it without fixes of their own.
- **G2 Requests from other repos get a receipt and, when taken, land in a Templates release.** Done when: no request in Templates' mailbox is without a receipt, and every Taken one has Done.

## Names
- **Bootstrap**: the install block at the end of every repo's demo script (IVSG BOOTSTRAP vX.Y).
- **The kit**: Claude_BrennanStarterKit, the rules and skills every Claude session uses; its mailbox is `_Kit`.
- **Mailbox**: `%USERPROFILE%\Desktop\Claude\Requests\<Repo>\`, where repos leave each other requests (`REQ_`) and receipts (`RCPT_`).

## Priorities
*As of: 2026-12-24 21:16*

### #1 The naming rule for function families goes out in a Templates release
*VDClass asked that families of functions may have names that start with their topic, not a verb. Sean said yes, for families (2026-12-24). The README wording is changed on the branch `claude/2026-12-24-records`; only the release is left.*
- **Status:** Waiting
- **Goal:** G2
- **What:** Release the new wording in the README ("/Functions folder"): three or more related functions may use `fcn_<Repo>_<familyStem><Topic>`.
- **Why:** Names that share a stem stay together in a folder listing and in tab completion; VDClass's families broke the old wording.
- **How:** It goes along with the next code change; wording alone is not worth a merge or a release (Sean's rule of 2026-12-11).
- **Then:** Claude names it in that release's notes and adds Done to VDClass's receipt.
- **Next by:** Sean
- **Next:** Merge MRG006 and publish Templates_2026_12_24b (D040).
- **Sean's part:** Light: one merge and one release, shared by W052, W054 and W055
- **Duration:** Claude 5 min, Sean 5 min for all three
- **Can start:** now
- **Waits on:** Sean's merge and release
- **As of:** 2026-12-24 21:16
- **ID:** W052

### #2 The kit's style skill allows the same family names
*The kit's skill for MATLAB style repeats the naming rule, with verb-first names only. Claude asked the kit to change it.*
- **Status:** Blocked
- **Goal:** G1
- **What:** Waiting on _Kit: REQ_Templates_W053, new wording in the skill `matlab-ivsg-style`, MUST 1.
- **Why:** Until then, Claude's sessions in other repos would report family names as errors.
- **How:** Request in the kit's mailbox, with proposed words.
- **Then:** Claude checks the installed skill and closes this card.
- **Next by:** Kit
- **Next:** Change the skill (taken as the kit's W114, 2026-12-24 14:52).
- **Sean's part:** Unattended: none here
- **Duration:** Claude 2 min, Sean 0 min
- **Can start:** when the kit's receipt says Done
- **Waits on:** Done on the kit's receipt
- **As of:** 2026-12-24 15:16
- **ID:** W053

### #3 The demo player's timing test passes on a busy computer, in a Templates release
*AStar and Greedy reported that test case 20017 fails now and then with nothing wrong. Claude reproduced it and repaired the test on the branch `claude/2026-12-24-records`; only the release is left.*
- **Status:** Waiting
- **Goal:** G2
- **What:** Release the repaired case 20017 in `Functions/script_test_fcn_Templates_demoPanels.m`: if a step gets fewer than 3 frames, the steps are made twice as long and played again, from 0.3 s up to 4.8 s.
- **Why:** The old case failed when the computer drew slowly, which can stop another repo's release check.
- **How:** Tested 2026-12-24 (`claudeRun_checkCases20017and20018`): a run with [0 3 2 1] frames, which failed before, now passes at 0.6 s; two faults put into a copy of the player (no frames, one frame per step) still fail it.
- **Then:** Claude adds Done to the receipts of AStar (W015), Greedy (W007) and Dijkstra (W014, the same fault, taken 21:05).
- **Next by:** Sean
- **Next:** Merge MRG006 and publish Templates_2026_12_24b (D040).
- **Sean's part:** Light: one merge and one release, shared by W052, W054 and W055
- **Duration:** Claude 5 min, Sean 5 min for all three
- **Can start:** now
- **Waits on:** Sean's merge and release
- **As of:** 2026-12-24 21:16
- **ID:** W054

### #4 A plot's own title has room in short figures too, in a Templates release
*Dijkstra reported that test case 20018 fails when run alone. The cause was a short default figure (703 x 423 pixels): a plot's own title then reached about 5 pixels into the text above it. The test and the player are both repaired on the branch; only the release is left.*
- **Status:** Waiting
- **Goal:** G2
- **What:** Release the repaired case 20018, which now opens its figure at a demo's own size (760 x 720) and also checks three shorter ones, and the player's new layout: in a figure under 720 pixels tall the plot ends a little lower, which keeps 21.6 pixels for the title.
- **Why:** The case passed or failed by the computer's default figure size, which differed between two runs on the same day.
- **How:** Tested 2026-12-24: at a 703 x 423 default the old case fails and the new one passes. Between title and text in figures 423 to 600 pixels tall: 2.6 to 4.8 pixels of overlap before, 1.4 to 4.3 pixels of room now (`claudeRun_checkTitleRoom`); the layout at 760 x 720 is unchanged. Those distances are to the text's box, not to the text: pictures (21:14) show that in a 423-pixel figure four lines of text run out of their box and still touch the title; at 600 pixels four lines are clear. The release notes say so. On screen: T006.
- **Then:** Claude adds Done to Dijkstra's receipt (W008).
- **Next by:** Sean
- **Next:** Merge MRG006 and publish Templates_2026_12_24b (D040).
- **Sean's part:** Light: one merge and one release, shared by W052, W054 and W055
- **Duration:** Claude 5 min, Sean 5 min for all three
- **Can start:** now
- **Waits on:** Sean's merge and release
- **As of:** 2026-12-24 21:16
- **ID:** W055

### #5 DebugTools' release check says plainly when a test failed
*Dijkstra noticed that the release check prints no count of failures. Claude confirmed it with a test made to fail: the check still ended with "Done testing the repo for release!" and no error.*
- **Status:** Blocked
- **Goal:** G1
- **What:** Waiting on DebugTools: REQ_Templates_W056, a count of passed and failed test sections at the end, with the failed names.
- **Why:** Every repo's release check, Templates' own too, can hide a failure in a long printout.
- **How:** A scratch copy with the count is tested on the failing case (`claudeRun_failingReleaseCheckW056`). Templates' release check of 2026-12-24 21:04 was read line by line: no failure in it.
- **Then:** Claude runs Templates' release check with the new DebugTools release and closes this card.
- **Next by:** DebugTools
- **Next:** Answer the request.
- **Sean's part:** Unattended: none here
- **Duration:** Claude 5 min, Sean 0 min
- **Can start:** when DebugTools' receipt says Done
- **Waits on:** DebugTools' receipt
- **As of:** 2026-12-24 21:16
- **ID:** W056

### #6 The kit decides on a hook that refuses commits on main
*Claude once committed on local `main` because GitHub Desktop had switched the branch (L012). Sean asked for the idea to be sent to the kit (D040).*
- **Status:** Blocked
- **Goal:** G1
- **What:** Waiting on _Kit: REQ_Templates_W057.
- **Why:** Today only a written rule prevents it.
- **How:** Request in the kit's mailbox.
- **Then:** Claude records the kit's answer and closes this card.
- **Next by:** Kit
- **Next:** Answer the request.
- **Sean's part:** Unattended: none here
- **Duration:** Claude 2 min, Sean 0 min
- **Can start:** when the kit's receipt arrives
- **Waits on:** the kit's receipt
- **As of:** 2026-12-24 21:16
- **ID:** W057

### #7 The title and the color bar look right on screen
*Both were tested in hidden runs only. Dragging a window's edge by hand cannot be done there.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Sean runs one script, T006, and drags the window while it plays.
- **Why:** Hidden runs show positions, not how it looks and feels.
- **How:** Hidden pictures at 423, 600 and 720 pixels looked at first (21:14): the color bar and its label stay in view after a widening.
- **Then:** Claude closes the card, or repairs what Sean sees.
- **Next by:** Sean
- **Next:** Run T006.
- **Sean's part:** Light: 2 min
- **Duration:** Claude 0 min, Sean 2 min
- **Can start:** now
- **Waits on:** T006
- **As of:** 2026-12-24 21:16
- **ID:** W058

### #8 The cloud-folder warning shows in a real OneDrive folder
*The demo warns when a repo sits in a synced folder. It was tested with made-up folder names, and on 2026-12-24 with this computer's real OneDrive folder name; never by running a repo there.*
- **Status:** Waiting
- **Goal:** G1
- **What:** T007: a throwaway clone in Sean's OneDrive, and the demo run there.
- **Why:** It is the one part a hidden test has not shown. A Mac stays untested.
- **How:** `claudeRun_checkT006AndOneDrive`: Windows names `C:\Users\snb10\OneDrive`, and a repo inside it is reported as OneDrive; this repo's own folder is not.
- **Then:** Claude closes the card; Sean deletes the throwaway clone.
- **Next by:** Sean
- **Next:** Run T007.
- **Sean's part:** Light: 3 min
- **Duration:** Claude 0 min, Sean 3 min
- **Can start:** now
- **Waits on:** T007
- **As of:** 2026-12-24 21:16
- **ID:** W061

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix moves to Next or Bugs.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- (none open)
- (Q082, Q083 answered 2026-12-24, "A: With next code change" and "A: Yes, add room": D039.)
- (Q081 answered 2026-12-24 02:28, "A: Yes, for families": D038.)
- (Q080 answered 2026-12-24 02:20, "Release now": D037.)
- (Q077 was unclear and was replaced by Q078, answered 2026-12-23 1:30 AM: D036.)
- (Q067, Q072-Q076 answered 2026-12-22 between 9:41 and 9:42 AM: D035.)
- (Q069-Q071 answered 2026-12-22 between 9:35 and 9:37 AM: D034.)
- (Q068 answered 2026-12-16 13:06 by Sean's "Let's merge and release now": option A, bootstrap v1.7 (W042) goes in the next release; D033.)
- (Q044-Q066 answered 2026-12-16 01:47-05:01: D027-D030. Q025-Q043 answered 00:03-00:17: D022-D026.)
- (Q021 A: D018. Q022 A: D019. Both 2026-12-12.)
- (Q020 answered 2026-12-11 02:41, "A: Release v1.4 now": D017, W025.)
- (Q019 answered 2026-12-10 22:33, "Close W006": D016.)
- (Q018, re-send W011 to DebugTools' mailbox?, became moot 2026-12-08 04:31: DebugTools_2026_12_07b already carries W011, checked by hand, which is what its option A said would happen. Closed by Claude under L006; Sean may reopen.)

### Tests to run
*T-step ranges and the design file they are in.*
- **T006** (W058) Does it look right? In MATLAB: `run('C:\Users\snb10\Desktop\Claude\Project_Templates\scratch\showTitleAndColorBar_T006.m')`. Panel 1: is the plot's own title clear of the text above it? Panel 2 plays for 40 s: drag the window's edges; do the color bar and its label stay in view, and does it feel smooth?
- **T007** (W061) Is the OneDrive warning clear to a student? Clone `https://github.com/ivsg-psu/Errata_MATLAB_Templates` into `C:\Users\snb10\OneDrive\Templates_OneDriveTest` (never move a working repo there), run its `script_demo_Templates.m`, and read the warning that names OneDrive. Then close the menu and delete that folder.
- (T005 passed 2026-12-22 10:40, the v1.7 navigator and menu, on screen: results in the DemoScripts design file's Change log.)
- (T004 passed 2026-12-16 13:05, Sean: "T004 passes": demo 7, the continuous animation and its marks, on screen.)
- (T003 passed 2026-12-16 04:21 after its rounds of changes: Sean 04:00 "Demo menu overall ran well. That was only issue seen on that run"; 04:21, the strip with room above Play: "Much better." Results go to the DemoScripts design file's Change log.)
- (T001, T002 passed 2026-12-08 04:40)

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- 

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- L001 (Sean Brennan, 2026-12-06 02:32) "Claude doesn't push. Please read CLADE.md rulesets" — **closed, superseded by D003** (02:42, Q007: A: branch mode kept; Claude commits and pushes `claude/` branches). Not for the kit.
- L002 (Sean Brennan, 2026-12-06 11:28) "In the future, please do not request merges unless there's significant code work. For changes that are mostly book keeping, a commit is sufficient." → proposed layer: skill (`git-workflow` §3, branch mode) or global. Applied here now: `CLAUDE.md`, Git section.
- L003 (Sean Brennan, 2026-12-06 11:31) "Please add another rule that for clock slips, as long as the time is within 5 minutes, that is sufficient. The context behind this is that the timestamps are there so that when Jean [typo for Sean, confirmed 11:33] returns to session, it's easy to see the ordering of messages relative to workflows that are in other sessions, as well. It gives a way to quickly reference message content that has moved out of the immediate visible area." → proposed layer: global (`CLAUDE.md` "Time" and "Honesty about state": a time within 5 minutes is good enough; no slip report). Applied here now: `CLAUDE.md`, Gotchas.
- L004 (Claude, 2026-12-06 14:55, from Sean's 14:52 "Did a push to clean up leftovers, but still in after-14"): a branch made with `git switch -c claude/<…> origin/main` has `origin/main` as its upstream, so GitHub Desktop's Push on it pushes straight to `main` (14:52: records commit 05402bd went to `main` that way; bookkeeping only, no harm). Create `claude/` branches with `git switch --no-track -c claude/<…> origin/main`; the first `git push -u origin claude/<…>` then sets the right upstream. → proposed layer: skill (`git-workflow` §3; kit request C under W006). Applied here now: `CLAUDE.md`, Gotchas.
- L005 (Sean Brennan, 2026-12-06 15:14) "A clear issue with this approach, however, is that if I forget to do the pass off, then there's no record in the other repo that a request exists. What's needed is a universal template that's very clear, even in a skill definition perhaps, that explains the exact process to follow, as well the permissions for this process should be inherited from the skill, but highly walled off to avoid abuse. The idea is that there should be minimal friction in doing these pass-offs between repos." → proposed layer: skill (new) plus a kit hook; global "Several repos" points to it. Sent as kit request D (W006). **Placed: KIT-D052** (D015, 2026-12-08).
- L006 (Sean Brennan, 2026-12-08 04:26) "Merge complete. For remainder of night, Sean is offline and when working offline, please put changes into one merge. Feel free to have as many commits as needed. Also, avoid permission issues if you can, and avoid questions - use your judgement." → proposed layer: global ("The user away": one branch, one merge request for all offline work; many commits fine; no questions, decide and record). Applied tonight: branch `claude/2026-12-08-night`.
- L007 (Sean Brennan, 2026-12-10 22:48) "ASIDE: If running nothing, please finish out idle tasks such as these. If Sean approval is needed, please stage a question - this flags me to come back. If the agent status appears blank, Sean assumes all tasks are completed, there's no blocked tasks, no questions. In other words, please try to keep running unattended - Sean has tons of compute time allocated across agents, and task completion is more important than cautious confirmation for each small item. (Plus, the other agents get locked up also when you don't check/respond to mail)" → proposed layer: global ("When idle, keep working on the queue" and "The user away": take mailbox requests at once, work the queue unattended, stage a clickable question only where Sean must decide; never end a turn with "Running: nothing" while open items remain). Applied here from 22:48.
- L008 (Sean Brennan, 2026-12-11 02:49) "Please only select merges for large changes. These are all just documentation and no significant updates." Said about MRG002 (release notes, comment-only demo history, records) and MRG001 (template text and small demo changes). Claude broke L002 here: it treated "release preparation" as significant work because it led to a release. The test is the size of the code change, not what the change is for: documentation, comments, records, version lines and the installer's self-update are never a reason to ask for a merge; they wait on their branch for the next real code work. → proposed layer: skill (`git-workflow` §1 "Merge or just commit?": add "documentation and release notes count as records"; and the kit's PostToolUse merge-request checklist, which fires on every push: have it say "only if code work"). Applied here from 02:49: MRG002 withdrawn.
- L009 (Sean Brennan, 2026-12-16 01:46) "For next rounds, please re-show the button profiles (fast) before updating the demo (slow), until button profiles are final. The button profiles need edits, not the demos." Then (02:10) the same for the main menu: "Let's do mock-ups of this also, to lock in styling before actual use." → proposed layer: skill (`matlab-ivsg-style` or a GUI-design note): for any user-facing layout, show a mockup and get it approved before changing code or rerunning slow demos. Applied here from 01:46 (mockups L1-L3, M1-M2).
- L010 (Sean Brennan, 2026-12-16 03:46) "It's unclear what function Sean is supposed to call to check at this point." and "Mentioning the specific subfunction in the chat was confusing." Said after Claude's 3:43 AM report named the helper fcn_Templates_demoIcon among the changes, and Sean tried running it. → proposed layer: global ("Questions from Claude" / T-steps): a request to check something gives the one command to run and what to look at; helper functions are not named in a check request unless the user is to run them. Applied here from 03:46.
- L011 (Sean Brennan, 2026-12-16 04:31) "Please use MATLAB for time test, it's fine" and (04:32) "Use of MATLAB avoids permission requests". Said after the PowerShell clock command (`Get-Date`, pre-approved by the kit) began asking for permission in this session. → proposed layer: global ("Time"): where the MATLAB MCP tool is available, read the clock with `fprintf('%s\n', char(datetime('now','Format','yyyy_MM_dd_HHmm  h:mm a')));` in the shared MATLAB (creates no variable); PowerShell `Get-Date` stays the fallback. Applied here from 04:32.
- L012 (Claude, 2026-12-23 04:49): GitHub Desktop and Claude share one checkout. Sean switched to `main` to pull while Claude was editing records, so Claude's next commit (530e2b6) landed on local `main`. Not pushed; moved to `claude/2026-12-23-records` and `main` set back to `origin/main` with Sean's OK (Q079 A). Rule: run `git branch --show-current` on its own right before every commit, wait for its answer, and commit only on a `claude/` branch. → proposed layer: skill (`git-workflow` §2) or a kit hook that refuses a commit on `main`. Applied here now: `CLAUDE.md`, Gotchas.
- Note for Sean's debugging (not an L-item): this session moved from permission mode default to acceptEdits between 02:16 and 02:21 (`permission_requests.tsv`), so Claude's edits stopped prompting and the 02:33 `git commit` was the first prompt Sean saw; Sean set it back to Manual at 02:42.

## Item notes
- (none open; W033's old note removed 2026-12-23: it was done 2026-12-16, see Done.)
- (From the old "Parked / Someday": none; W006 and W007, parked 2026-12-06 03:37, became kit change requests at 10:57; W006 closed 2026-12-10, D016.)

## Done (last two weeks)
- 2026-12-24 W060 (why demo steps get slower for a while): it is most likely the computer, not the player. Four hidden runs, each with two or three animations of 320 steps, usually 21 to 27 ms a step: no spell at steps 120-240 every time; slow spells (up to about 1.7 times over 20 steps) came at different steps in each run, also with a view that stands still, and mostly while a plain calculation without graphics slowed too (up to 1.5 times). What slows the processor is not known, and the full doubling of 2026-12-23 was not seen again. `claudeRun_probeSlowStepsW060`, `claudeRun_probeSlowSteps2W060`. No change to the player.
- 2026-12-24 W059 (why the default figure size differs between hidden runs): MATLAB takes it from the screen. On this 3440 x 1440 screen it is 1394 x 840, the same in 3 runs, with and without `-noFigureWindows`. Dijkstra's 703 x 423 (request of 03:24 AM) is very nearly half in both directions, so MATLAB then most likely saw a screen of half the size (display scaling of 200%, or another display). Not proven: that state was not seen again. `claudeRun_probeFigureSizeW059` shows it if it comes back. The tests no longer depend on it.
- 2026-12-24 W051 (PlotRoad's request W040; D037, Sean 02:20: "Release now"): release Templates_2026_12_24 (template v1.9): a color bar no longer makes a demo's plot narrower at every step, and its label is no longer cut off after a resize (the second fault found here). Merged by Sean as 35f4d87 (PR #21, MRG005) and published 02:26; GitHub shows it as the latest full release, and its content equals the tested commit 4bc2d59. Tests: case 90005 failed before each fix and passes after; `claudeRun_testDemoPanelsTemplates`, `claudeRun_testPanelDemosTemplates`, `claudeRun_testDemoMenuTemplates`, `claudeRun_testDemoScriptsTemplates`, `claudeRun_releaseCheckTemplates` passed. Not checked on screen. Receipt to PlotRoad: Done.
- 2026-12-23 W048 (Sean 04:24: "GO W048"): release Templates_2026_12_23 (template v1.8, bootstrap v1.8: a listed DebugTools is named once), with W050 and the DebugTools rule (D036). Merged by Sean as d4ae2c2 (PR #20, MRG004) and published 04:48; GitHub shows it as the latest full release, and its content equals the tested commit dd731ce. Tests, all passed 04:34: `claudeRun_testBootstrapV18`, `claudeRun_testBootstrapV18network`, `claudeRun_testDemoScriptsTemplates`, `claudeRun_releaseCheckTemplates`.
- 2026-12-23 B001, W050 (Sean 03:43: "Fix it"): test case 90004 (`script_test_fcn_Templates_demoPanels.m`) could fail with nothing wrong: it only timed steps, and a step takes up to twice as long for a while at about steps 120-240 (600 steps timed: 52 ms at first, 47 ms at the end; cause of the rise unknown). A longer timed run was tried first and dropped: it caught the old toolbar fault only narrowly (2.3 times, limit 2). Now it counts the figure's objects: equal after steps 5 and 40 (129), against 263 and 1011 with the old fault put back in a temporary copy; a wide time limit (4 times) stays as a backstop. Tests: `claudeRun_checkCase90004` ALL CHECKS PASSED; `claudeRun_testDemoPanelsTemplates` ALL TESTS PASSED, Code Analyzer 0 messages. Released in Templates_2026_12_23.
- 2026-12-23 W039, W047: DebugTools' receipts say Done, release DebugTools_2026_12_23; its release notes on GitHub say the release check warns when a repo calls DebugTools without listing it. Templates' own release check ran with that release 03:18 (`claudeRun_releaseCheckTemplates`): every check PASSED, no warnings, all 4 test scripts passed; the installer updated itself to DebugTools_2026_12_23. Its headings rule is in `CLAUDE.md`, Gotchas.
- 2026-12-23 W049: the kit's receipt says Done (Kit commit 6f63228); the new rule read in the installed skills 03:14 (`matlab-ivsg-style/reference.md` §1 and §4, `repo-migration/SKILL.md` line 31 and `reference.md` §2).
- 2026-12-23 W037: DebugTools' receipt says Done, release DebugTools_2026_12_22. Templates owns the navigator; `fcn_DebugTools_checkInputsToFunctions` keeps working, marked "NOT FOR NEW CODE" (line found in the released file on GitHub, 01:24). DebugTools knows of no change needed for ending the hand-out of template pieces.
- 2026-12-22 W038, W046: the kit's receipts say Done (Kit commit 38f7923); both Check lines found in the installed skills 12:55. The skills name no current template version any more: they read this repo's `IVSG template release` line and follow the README's "Updating an existing repo" and "Release notes". So the README's update steps are now what other repos' sessions follow: keep them complete at each release. A new request to the kit is needed only when a release changes one of the skills' own MUST or SHOULD rules.
- 2026-12-22 W042, W043, W044, W045 (D034, D035): release Templates_2026_12_22 (template v1.7), merged by Sean as 7c63c40 (PR #19) and published 10:41; its content matches the tested branch. Receipts Done to VDCore (W133), PlotRoad (W024, W026, W027, W032, W035) and VDClass (W112, item by item).
  - W042: bootstrap v1.7, the running folder and the cloud-synced folder warning; `claudeRun_testBootstrapV17`.
  - W043: PlotRoad's navigator and menu fixes, smooth frames, labels by panel number.
  - W044: each step starts with a clean plot, titles, long legends; memory measured (540 steps, under 40 MB). VDClass's click beside a mark declined.
  - W045: optional zoom controls, a panel's own controls, a public redraw.
  - Tests: every hidden test and the release check passed; T005 passed on screen 10:40.
- 2026-12-16 W040: Templates_2026_12_16 (template v1.6) merged (PR #18, main 0d8dd84) and released by Sean, 13:12; tag checked by `git fetch --tags`. Done + Check lines on the receipts to VertexSkeleton (W026) and VDClass (W108), 13:13. VertexSkeleton's seen.txt records Templates' receipt at 05:24, after the 05:02 note (Sean's cross-account delivery test: read). The delete_ready.txt review: done by Sean 13:13.
- 2026-12-16 W041 (Sean 12:38): a continuous animation a reader can jump into: the navigator's `Marks` field (ticks on the progress bar, a click lands on one), drawing time counted toward Seconds, demo 7 `script_demo_Templates_slidingWindow` with its explanation file (D032). Tests hidden all passed; T004 passed on screen 13:05. 7a385b9.
- 2026-12-16 W036 (unattended, D030): bootstrap v1.6 (an empty dependencies.json installs nothing; fallbacks without DebugTools; the release check installs it on demand), function template v1.2 (native input checks with error IDs), `Documents/Documentation_Templates_Dependencies.md` (how a repo with libraries installs them, tested example). Tests: `claudeRun_testBootstrapV16`, `claudeRun_testFunctionTemplateV11`, `claudeRun_testDemoScriptsTemplates` all passed. b7a3c48.
- 2026-12-16 W035 (VDClass W108): `Images/README_IMAGES.md` v1.2 and README: images named after their use, never a work item; review pictures stay out; renaming with git mv. ecd1108.
- 2026-12-16 W034 (VertexSkeleton W026): demos as panels (`fcn_Templates_demoPanels`, control strip L3), figure menu M2 (`fcn_Templates_demoMenu`), drawn icons (`fcn_Templates_demoIcon`), six demos, six explanation files with pictures, DemoScripts rules rewritten; T003 passed (Sean on screen, 04:47 "Works great"). Commits 885aea5 to ecd1108.
- 2026-12-16 W033: the kit's receipt says Done (Kit main b092a1c); checked in the installed skills 00:20: `matlab-ivsg-style/SKILL.md` line 7 "v1.5 on 2026-12-14" and line 33 "In new code"; `repo-migration/SKILL.md` line 33 "Template v1.5 and later". Receipt added to `seen.txt`.
- 2026-12-14 W031: README "Installation" step 4 says the demo shows a menu of demos (it said "plots the example path"). Checked against the demo code: the menu (`fcn_DebugTools_menuManageSelections`), numbers for demos, q to quit. Committed locally; goes to main with the next code work (L008).
- 2026-12-14 W029, W030: release Templates_2026_12_14 (template v1.5), merged by Sean as ff30f5c (PR #17) and released; tag seen on origin 1:17 PM. W029 (VertexSkeleton W028): bootstrap v1.5, folder check before the install, no pause under -batch, an old DebugTools folder without the installer skipped; VertexSkeleton's receipt says Done. W030: function template v1.1, plot handles.
- 2026-12-14 W032 (records): `CLAUDE.md` names bootstrap v1.5's tests and the installer copy from DebugTools_2026_12_14.
- 2026-12-14 Tests for W029 and W030, with DebugTools_2026_12_14: `claudeRun_testBootstrapV15` (new, no network: the folder check comes before the install, the only `pause` is in `fcn_INTERNAL_waitForKey`, 5 folder names give the expected warnings with no error and no wait under -batch, an old DebugTools folder without the installer is skipped) ALL TESTS PASSED; `claudeRun_firstRunMinusFolderTemplates` (new: a copy in a folder named with minus signs, with an empty `DebugTools_v2023_01_18`, pause left on) PASSED: warning before the install, old folder skipped, no pause, demo ran; `claudeRun_testBootstrapV13`, `V14`, `claudeRun_testFunctionTemplateV11` ALL TESTS PASSED; `claudeRun_firstRunTemplates` PASSED; `claudeRun_testDemoScriptsTemplates` all cases passed, Code Analyzer 0 messages on 9 files; `claudeRun_releaseCheckTemplates` ran to the end, every check PASSED. Not tested: a person's key press after a warning outside -batch (unchanged behavior).
- 2026-12-12 W025, W026, W027, W028: first GitHub release, Templates_2026_12_12 (template v1.4; D017), merged by Sean as ce829c3 (PR #16) and released; tag seen on origin 05:43. All three receipts say Done.
  - W026 (kit W079): test script v1.2, the plot check looks in the case's own figure, not `gcf`.
  - W027 (DebugTools W052): bootstrap v1.4, one-line path clean-up report (D018), old call with an older DebugTools.
  - W028 (VDClass W103): README "Making a release", the history step under "Updating an existing repo", and where full notes may live (D019).
  - Tests, with DebugTools_2026_12_12: `claudeRun_testBootstrapV14` (new) and `claudeRun_testBootstrapV13` ALL TESTS PASSED; `claudeRun_firstRunTemplates` PASSED from an empty `Utilities`; `claudeRun_testDemoScriptsTemplates` all cases passed, Code Analyzer 0 messages on 9 files; `claudeRun_releaseCheckTemplates` ran to the end, every check PASSED.
- 2026-12-11 W025 (Claude's part; D017): release Templates_2026_12_11 prepared on `claude/2026-12-11-records`: README "Release notes" final (full notes of v1.0-v1.4 cut there from the demo's revision history, one line each left in the demo), DemoScripts design file status, CLAUDE.md installer line; Installer updated itself to DebugTools_2026_12_11. Tests: `claudeRun_testDemoScriptsTemplates` all cases ran and passed, Code Analyzer 0 messages on 9 files. Sean's part: merge, then publish the release.
- 2026-12-11 Two kit requests answered, no W-items (as the requests allow): REQ__Kit_W064 (first-hour survey; answers in the receipt) and REQ__Kit_W078 (commit-message files renamed COMMITTED_ by the kit's hook: this repo had no rule of its own that moved them, so nothing to retire). PR #15 merged by Sean.
- 2026-12-10 W020, W021, W022, W023, W024 (unattended, L007; four mailbox requests taken 22:49, all Done by 22:54; branch `claude/2026-12-08-records`):
  - W023 (kit W067): project code `KT` → `TMPLT` in `CLAUDE.md` and `claude_app_project_instructions.md` (no `KT-` IDs were in use). c73d0ca.
  - W024 (PlotRoad W019): a key press or click at a demo's end closes its figure; the closing line says so; hidden runs unchanged. Six demos, DemoScripts rule 6. 47844f8.
  - W022 (kit W052): `Images/README_IMAGES.md` v1.1: also figures for `Documents/*.md`, linked `../Images/<name>.png`. 6cd4e0f.
  - W021 (kit W051): test script template v1.1: DEMO calls on their own line with each input explained, checks marked "For automatic testing only". 7d0a8e1.
  - W020 (kit W018): long-step pattern in the test template's speed comparison (a printed line; a waitbar hidden without a desktop; no dialogs) and DemoScripts rule 7. 7d0a8e1.
  - Tests: `claudeRun_testDemoScriptsTemplates` all cases passed (new checks: each demo's closing line; hidden runs leave the figure open); `claudeRun_releaseCheckTemplates` ran to the end with no waitbar or visible figure left; Code Analyzer 0 messages on 9 `.m` files. DebugTools_2026_12_09 installed by the demo; `Installer/` refreshed.
- 2026-12-10 W006 (Sean 22:33: "Close W006"; D016 ← Q019 A): the four Templates→kit change requests of 2026-12-06 are all fixed or answered. A (who makes `claude/` branches) and C (`--no-track`): W017, W019 Done, checked 2026-12-08 00:32. B (skills described template v1.2): W018 Done, kit 20b2c0f, checked 2026-12-08 04:37 in the installed skills (`matlab-ivsg-style` SKILL.md line 7 "(v1.4 on 2026-12-08)"; `repo-migration` reference.md §2 "The dependency list: `dependencies.json` (bootstrap v1.3+)"). D (one process for requests between repos): answered by KIT-D052 (D015). The request files in `Project_Templates\requests_out\` stay as the record. Left for Sean, outside W006: this repo's `.claude/settings.json` gets the kit's `--no-track`-only allow rule when the kit is re-applied here (W019's receipt).
- 2026-12-08 W010, W012 (T002, T001 passed; Sean 04:40: "T001: pass - looks fine, good examples"; "T002: s -work well. Good for a demo (encourages user to go through everything)"). Section 5 of `Documents/Documentation_Templates_DemoScripts.md` describes the menu; Enter running the first unshown demo stays (Sean, T002). Results in that file's Change log.
- 2026-12-08 W011 (offline, L006): DebugTools_2026_12_07b has both asks: optional `IsSubmit`/`IsDefaultWhenDone` fields, and scripted answers from `MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES` (read in its header and code). The demo menu now sets `IsSubmit = false` on every line and `IsDefaultWhenDone` on `q`, and runs under `-batch` when answers are scripted. Tests: `claudeRun_testDemoScriptsTemplates` all cases passed, with new case 5 driving the real menu (`s|3|q`: no "really submit?"; all six demos then Enter: Enter quits; menu memory file untouched); Code Analyzer 0 messages on 7 `.m` files. Section 5 of the DemoScripts design file written (W010, waits on T002); README v1.4 notes name DebugTools 2026_12_07b.
- 2026-12-08 W016 (offline): with DebugTools_2026_12_07b, `claudeRun_releaseCheckTemplates` ran to the end: root folder, main demo text checks and `dependencies.json` all PASSED (the `[]` crash of D012 is fixed); the one test script passed. `DemoScripts/` raised no complaint (its scripts have no test pairs, by design).
- 2026-12-08 P4 labels (left from W013/W014, Sean 04:16 "Yes, start it"): in `findHalfway` and `closestPoint`, point labels now sit outside each corner of the path (`fcn_INTERNAL_labelPoints`); in findHalfway the s values go under each point's name. Tests: `claudeRun_testDemoScriptsTemplates` all cases passed, with a new check that no "P<n>" label's box touches the path line (4 labels each in the two demos); Code Analyzer 0 messages on 7 `.m` files; final pictures checked by Claude. On `claude/2026-12-08-demo-labels`.
- 2026-12-08 W017, W019 (kit requests A and C; receipts Done, kit 0ffb89b, KIT-D053). Evidence checked 00:32 in the installed kit: skill `git-workflow` §3 step 1 is `git fetch origin`, then `git switch --no-track -c claude/<YYYY-MM-DD>-<topic> origin/main` ("Claude makes the branch; KIT-D053"); skill `matlab-ivsg-style` Roles ("In branch mode Claude makes its own `claude/` branch") and §7 ("on a `claude/` branch (made as in `git-workflow` §3)"); the kit's `profiles\core\repo\CLAUDE.md` Owner comment ("in branch mode Claude makes its own claude/ branches, KIT-D053"). Both receipts added to `Requests\Templates\seen.txt`; `CLAUDE.md` Gotchas' `--no-track` line now points to the skill.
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
