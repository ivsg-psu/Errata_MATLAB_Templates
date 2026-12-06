# Work queue: Templates   (updated 2026-12-06)
Next IDs: Q009 · S001 · W007 · D005 · T001 · B001 · L002 · R001
<!-- Kit v0.9. Read at session start by the startup hook (first ~120 lines), so keep the important parts near the top and the file under ~150 lines. Claude updates the ID ledger in the same edit that assigns an ID. -->

## Now
*What Claude is actively doing; at most two items, each with what "done" looks like.*
- 

## Next
*Ordered. Format: `W### [P1|P2|P3] Title — done when: … — links: Q/D/B IDs`*
- W005 [P1] Bootstrap v1.3 first-run test: the demo from a temp copy of the repo with no `Utilities` folder (downloads DebugTools from GitHub), so the `Installer/` copy is what runs — done when: the demo ends with no error and `Utilities` holds the newest DebugTools — links: Q004, W003
- W006 [P3] Kit fix to propose at the weekly review: who creates `claude/` branches. D004 says Claude (as skill `git-workflow` §3); the comment on `CLAUDE.md`'s Owner line ("creates branches") and skill `matlab-ivsg-style` §7 ("a `claude/` branch the owner made") say the owner — done when: the kit says one thing in all three — links: D004
- W004 [P2] Fill in CLAUDE.md (Purpose, Commands, Layout, Related repos: DebugTools) with the repo owner — done when: no `<...>` placeholders left

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix moves to Next or Bugs.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- Q004 (2026-12-06 02:34) May Claude run W005 (the demo from a temp copy of the repo with no `Utilities`; downloads the newest DebugTools release from GitHub into that temp copy, then the temp copy is removed)? A: yes (recommended: the only way to test the `Installer/` copy); B: Sean tests it by hand; C: skip.
- Q002 (2026-12-06 02:16) Offline first run with no DebugTools installed: accept that it now ends in the installer's own error ("connect and run again, or copy a whole Utilities folder…") in place of the bootstrap's? A: accept (recommended; same outcome, clearer message; what v1.3 does now); B: keep a bootstrap-side message before calling the installer.

### Tests to run
*T-step ranges and the design file they are in.*
- 

## Blocked
- 

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- 

## Parked / Someday
- 

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- L001 (Sean Brennan, 2026-12-06 02:32) "Claude doesn't push. Please read CLADE.md rulesets" — **closed, superseded by D003** (02:42, Q007: A: branch mode kept; Claude commits and pushes `claude/` branches). Not for the kit.
- Note for Sean's debugging (not an L-item): this session moved from permission mode default to acceptEdits between 02:16 and 02:21 (`permission_requests.tsv`), so Claude's edits stopped prompting and the 02:33 `git commit` was the first prompt Sean saw; Sean set it back to Manual at 02:42.

## Done (last two weeks)
- 2026-12-06 W001, W002, W003: bootstrap v1.3 (D002) committed and pushed on `claude/2026-12-06-template-v1.3` (D003), commit fcc289f; Sean merged it to main 9d2e4dc (PR #5) at 02:45. `Done:` lines added to both DebugTools request files. Tests: `Project_Templates\scratch\claudeRun_testBootstrapV13.m` ALL TESTS PASSED (10 cases, 02:28); Code Analyzer 0 messages; `claudeRun_demoTemplates.m` demo ran to the end (02:32) with DebugTools_2026_12_05 already installed, `fcn_DebugTools_cleanPath` found and called. `Installer/` copy refreshed by Sean (DebugTools_2026_12_05). Request files: `Done:` waits for Sean's merge.
- 2026-12-06 Project set up from Claude_BrennanStarterKit (core, matlab).
