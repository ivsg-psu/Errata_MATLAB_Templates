# Decisions: Templates
<!-- Kit v0.9. Append-only: add entries at the bottom; never edit an old one. To change a decision, add a new entry that says "supersedes D###". Decisions in the words of the person who made them. -->

## Entry format

```
## D### · YYYY-MM-DD HH:MM ET · <who decided>
<What was decided.>  ← <Q-ID or S-ID it answers, if any>
Why: <reason>
Affects: <W-IDs, files, skills>
```

---

## D001 · 2026-12-06 · Sean Brennan (sbrennan@psu.edu)
Set up this repo from Claude_BrennanStarterKit with profiles core, matlab.
Why: uniform behavior across projects.
Affects: CLAUDE.md, .claude/, Documents/Claude/.

## D002 · 2026-12-06 02:18 ET · Sean Brennan
"Q001 (A)": build bootstrap v1.3 from both DebugTools change requests (`from_DebugTools_2026-12-04.md`, `from_DebugTools_2026-12-05.md`) plus the refresh of the `Installer` copy, all together, on branch `claude/2026-12-06-template-v1.3` (created by Sean). ← Q001
Why: every repo then moves to the bootstrap once, not twice.
Affects: W001, W002, W003; `script_demo_Templates.m`, `dependencies.json`, `Installer/fcn_DebugTools_autoInstallRepos.m`, `README.md`.

## D003 · 2026-12-06 02:42 ET · Sean Brennan
"I'll need to debug this further. I changed the session setting back to Manual. Let's see how the new rulesets work and keep this in branch mode. That does solve some problems. So Q007 (A)": this repo stays in branch mode (Claude commits and pushes only `claude/` branches; Sean merges). Supersedes L001 ("Claude doesn't push", 02:32) and the 02:34 "Claude does not commit". ← Q007 (Q005, Q006 withdrawn)
Why: the rules were changed to branch mode on purpose, because git permission prompts came almost constantly when Sean made every commit. The surprise at 02:33 came from the session's permission mode, which had moved from default to acceptEdits between 02:16 and 02:21 (`permission_requests.tsv`), not from a lost rule.
Affects: CLAUDE.md Git line (unchanged), L001, W001-W003 commit.

## D004 · 2026-12-06 02:45 ET · Sean Brennan
"You just answered the question - I can see, laugh." Taken by Claude as Q008: A (Claude's best guess, said so in the chat): Claude creates its own `claude/` branches from `origin/main` (`git switch -c claude/<date>-<topic> origin/main`, as skill `git-workflow` §3 says); Sean merges. ← Q008
Why: fits branch mode (D003), and the command is pre-approved, so it needs no prompt.
Affects: the comment on `CLAUDE.md`'s Owner line ("creates branches") and skill `matlab-ivsg-style` §7 ("a `claude/` branch the owner made") disagree with this; a kit fix is proposed (work queue).
Confirmed by Sean, 2026-12-06 02:46: "Q008(A)" (he added: "I'm used to doing that part").

## D005 · 2026-12-06 02:59 ET · Sean Brennan
"Q009 (A)": this repo has no files Claude must never open; it is a public template. `CLAUDE.md`'s "Never open" section says none, and `.claude/settings.json` needs no deny lines for it. ← Q009
Why: nothing private is kept in the template repo.
Affects: `CLAUDE.md` (Never open), W004.

## D006 · 2026-12-06 03:00 ET · Sean Brennan
"Q002 (A) - Offline first runs have no alternative than to fail.": an offline first run with no DebugTools installed ends in the installer's own error ("connect and run again, or copy a whole Utilities folder…"); the bootstrap adds no message of its own. As built in bootstrap v1.3. ← Q002
Why: with nothing installed and no network, the run cannot succeed either way; the installer's message is the clearer one.
Affects: bootstrap v1.3 (no change), `Documents/Claude/requests/from_DebugTools_2026-12-05.md` (its open point, item 3).

## D007 · 2026-12-06 03:29 ET · Sean Brennan
"I agree, good suggestions. Q010 (A)": template versions at two levels. Each template file keeps only its own `IVSG template: <kind> vX.Y (date)` line, changed only when that kind of file changes. Each repo carries one `IVSG template release: vX.Y (date)` line in its demo header, naming the ruleset the repo follows. README "Release notes" lists each release's file versions. ← Q010 (Sean's first idea: both versions on every file's line)
Why: the release stamp on every file would need editing in every file of every repo at each release, or drift; one stamp per repo plus the table gives the same traceability.
Affects: `script_demo_Templates.m` header, `Functions/fcn_Templates_calculatePathLength.m` (function v1.0 line), `README.md`; W007 (skill `matlab-ivsg-style` should name the release line).

## D008 · 2026-12-06 11:05 ET · Sean Brennan
"Q011: (A) C:\Users\snb10\Desktop\Claude\_Kit": the kit's two change requests (W006) go into the kit repo, and the kit repo is an approved folder on this computer: read, plus writing change requests only (KIT-D049). Recorded in `CLAUDE.local.md`. ← Q011
Why: the kit session takes requests from its own repo, so nothing depends on Sean carrying files by hand.
Affects: W006; `CLAUDE.local.md` approved folders. Found at 11:06: the kit repo has no `Documents\Claude\` folder (its records are in `docs\`), so where the files go inside it is Q012.

## D009 · 2026-12-06 11:09 ET · Sean Brennan
"Q012 (B)": the two kit requests stay in `C:\Users\snb10\Desktop\Claude\Project_Templates\requests_out\`; Sean hands them to the kit session himself. Nothing is written in the kit repo. ← Q012
Why: the kit repo has no `Documents\Claude\requests\` folder for its session to read; the global rule says such a request waits.
Affects: W006 (stays open until Sean confirms the fixes).

## D010 · 2026-12-06 12:22 ET · Sean Brennan
"Question 013, A": the DemoScripts folder, its demo scripts and the demo menu (W009) are template release v1.4, not part of v1.3: main demo v1.4, a new kind "demo script v1.0", README release notes "2026_12_06b (in progress)". ← Q013
Why: v1.3 was already announced to other repos; a separate release keeps what each repo moved to clear.
Affects: `script_demo_Templates.m` header (as built), `README.md` release notes (as built).

## D011 · 2026-12-06 14:40 ET · Sean Brennan
"Item 1.1 Yes, let's fix it now.. Question 015A": the demo's RepoShortName comment spells out the two debug flag names, which DebugTools' release check looks for as text, before this branch is merged. ← Q015
Why: without them, every repo made from the template fails two release-check lines (VDClass fixed the same on 2026-12-02).
Affects: `script_demo_Templates.m` (EDIT HERE comment; history entry).

## D012 · 2026-12-06 14:40 ET · Sean Brennan
"Item 1.2 has already been fixed in debug tools. And the fix should show up in the next release. ... Question 016C": no change request for the release check's crash on `dependencies.json` = `[]` (line 691 of `fcn_DebugTools_testRepoForRelease`, DebugTools_2026_12_05). ← Q016
Why: already fixed in DebugTools, coming in its next release.
Affects: W016 (rerun the release check on that release, to confirm `DemoScripts/` is accepted).

## D013 · 2026-12-06 15:02 ET · Sean Brennan
"Q014 (A)": the DebugTools request (`from_Templates_2026-12-06_c.md`, W011) goes into the DebugTools repo's `Documents\Claude\requests\`, copied there by Claude; the DebugTools repo becomes an approved folder on this computer, read plus writing change requests only (KIT-D049). ← Q014
Why: the DebugTools session checks that folder at start, so nothing depends on Sean carrying files by hand.
Affects: W011; `CLAUDE.local.md` approved folders and `CLAUDE.md` Related repos once Sean gives the repo's path (asked 15:03).

## D014 · 2026-12-06 15:14 ET · Sean Brennan
Supersedes D013. "I think there was some confusion. On my part. When the option was given to pass requests by path, I assumed that I would take the path given here and share it with the other agent, where they could perform a read. I've already done that with debug tools, and the issue is already in process.": the DebugTools request (`from_Templates_2026-12-06_c.md`) was delivered by Sean, by path, and DebugTools is working on it. Claude copies nothing; the DebugTools path is not added. ← Q014 (closed)
Why: already done. Sean added: "A clear issue with this approach, however, is that if I forget to do the pass off, then there's no record in the other repo that a request exists." The general fix is kit request D (W006, L005).
Affects: W011 (waiting on DebugTools, delivered); W006 request D.

## D015 · 2026-12-08 01:37 ET · Sean Brennan
"Q017: A: Count D as answered": kit request D (L005, one low-friction, walled-off process for requests between repos) is answered by KIT-D052 (shared `Requests\` folder, skill `change-requests`, start-up hook). It is not re-sent and comes off W006. ← Q017
Why: KIT-D052 gives the shared mailbox, the skill and the hook that lists requests and receipts.
Affects: W006 (only W018 left, then Sean's confirmation); L005 placed in the kit.
Also at 01:37, Q018 (re-send W011's DebugTools request through the shared folder): not decided. Sean: "Wait. Mailbox is not yet installed on DebugTools. Revisit this question later." Q018 stays open, same options.

## D016 · 2026-12-10 22:33 ET · Sean Brennan
"Close W006": W006, the umbrella for the four Templates→kit change requests of 2026-12-06, is closed. Sean's own condition (2026-12-06 10:55: close "once I can confirm that the issue has been passed along and fixed") is met: requests A and C Done (kit receipts, checked 2026-12-08 00:32), B Done (kit 20b2c0f, checked in the installed skills 2026-12-08 04:37), D answered by KIT-D052 (D015). ← Q019 (A)
Why: every request was passed to the kit and fixed or answered, with evidence checked in the installed files.
Affects: W006, W017, W018, W019 all closed; nothing waits on the kit from Templates.

## D017 · 2026-12-11 02:41 ET · Sean Brennan
"A: Release v1.4 now": make the first GitHub release of Templates, holding template v1.4; Claude marks v1.0-v1.4 released on a branch and writes the release notes; Sean merges, then drafts the release. ← Q020 (A)
Why: v1.4's notes were complete and its requests all Done; no release of the template existed yet.
Affects: W025; README "Release notes"; script_demo_Templates.m revision history (full notes cut to the README, one line each left); release name Templates_2026_12_11 (chosen by Claude: repo short name plus date, as IVSG library releases are named).

## D018 · 2026-12-12 (answered between 3:55 and 5:33 AM ET) · Sean Brennan
"A: One line": at each demo start the bootstrap asks `fcn_DebugTools_cleanPath` for its one-line report, in every IVSG repo. ← Q021 (A)
Why: since DebugTools_2026_12_12 the clean-up prints nothing unless asked (DebugTools' request W052).
Affects: W027; bootstrap v1.4.

## D019 · 2026-12-12 (answered between 3:55 and 5:33 AM ET) · Sean Brennan
"A: README, or a file if long": full release notes live in the README's "Release notes"; a repo with a long README may keep them in `Documents/Documentation_<Repo>_ReleaseNotes.md`, linked from that section. ← Q022 (A)
Why: VDClass's README is long, and its old entries would nearly double it (VDClass's request W103).
Affects: W028; README "Making a release"; the comment above the demo's revision history.

## D020 · 2026-12-14 12:54 PM ET · Sean Brennan
"A: Resume now": the hold of 2026-12-12 5:43 AM ends, to build bootstrap v1.5 (W029). Then, 12:55 PM: "The vertex skeleton item is medium to high importance because it's a clear bug that breaks installs on other repos if they copy the template. Debug Tools is fixing this now, and should soon have a release ready. This may require us to hold here until that is done." ← Q023 (A)
Why: VertexSkeleton's bug B024 breaks installs; DebugTools' installer fix may change what the bootstrap should do about minus signs.
Affects: W029 (written, untested, waits on DebugTools' release).

## D021 · 2026-12-14 about 1:00 PM ET · Sean Brennan
Release v1.5 holds W029 (bootstrap v1.5) and W030 (plot handles in the function template); W031 (README install step) was not chosen and stays Low in the queue. ← Q024 (W030 selected)
Why: Sean, 12:56 PM: "since we're going to have to do a new release on templates anyway, let's go ahead and pull up a to-do list to see what should be included in that new release."
Affects: W029, W030, W031; README "Release notes" (v1.5, in progress).

## D022 · 2026-12-16 00:03 ET · Sean Brennan
"A: Approve read-only": Claude may read VertexSkeleton's scratch copies of its demo navigator and its test (one folder, read only), added to `CLAUDE.local.md`. ← Q025 (A)
Why: to compare the navigator with Templates' demo design (REQ_VertexSkeleton_W026).
Affects: W034.

## D023 · 2026-12-16 00:03-00:10 ET · Sean Brennan
Templates takes VertexSkeleton's panel navigator itself, not through DebugTools. Sean, Q026: "(B) and we are going to deprecate DebugTools behavior of distributing template out. It makes more sense for Template to have this behavior. If helper functions for the demo toolset correspond to a small but self-contained code set, let's put that into its own repo, for example DemoHelper. We can make that decision and, if needed, to that transfer after we fix up template menu system first, to work through any detail-level edits or fixes." Details: the navigator lives in `Functions/` with its test script (Q028 A); a copy in another repo is renamed `fcn_<Repo>_demoPanels` (Q029 A); all six demos move to panels (Q030 A); a "Close" button plus q/Escape ends a demo (Q031 A); no minimum seconds per step (Q032 C); one `Documentation_<Repo>_DemoExplanation_<topic>.md` required for every demo (Q034 B); `demoStartPanel` supported (Q035 A). ← Q026 (B), Q028-Q032, Q034, Q035
Why: one look and controls for every repo's demos; hidden testing; panel counts an explanation can cite.
Affects: W034; DemoScripts design file sections 3-5; main demo v1.7, demo script v2.0.

## D024 · 2026-12-16 00:10-00:17 ET · Sean Brennan
The demo menu becomes a figure menu in Templates' own code, replacing the Command Window menu (Q037 A). Sean, Q033: "(B) with no dependence on DebugTools if possible. See as well VertexSkeleton's function input/output testing that uses MATLAB's native testing. This is so much faster than DebugTool calls that plan now is to deprecate DebugTools input checking also. So, when building out this menu system, goal is to eventually and quickly remove dependency on DebugTools install. We'll still keep the JSON file describing THIS repos dependencies, which if not empty, requires us to install DebugTools auto-installer. But I think Templates may be able to run without dependencies, as demonstration examples are very simple cases - and simpler cases can be made easily that do not require, for example, Path install." The input-check pattern is the navigator's (arguments block plus gated checks; Q036 A). In a second batch: bootstrap v1.6 installs DebugTools only when `dependencies.json` is not empty (Q038 A), with plain-MATLAB fallbacks for its DebugTools helpers when DebugTools is absent (Q040 A); the function template's input checks move to the native pattern (Q039: input checks only; the release check stays on DebugTools). ← Q033 (B), Q036-Q040
Why: native checks are much faster; Templates' simple examples need no libraries.
Affects: W034 (menu), W036 (batch 2), W037 (request to DebugTools).

## D025 · 2026-12-16 00:03 ET · Sean Brennan
"A: Take it after W026": VDClass's image-naming request goes in tonight, after the demo panels. ← Q027 (A)
Affects: W035; `Images/README_IMAGES.md`, README.

## D026 · 2026-12-16 00:17 ET · Sean Brennan
Goals G1 and G2 approved as drafted (Q041 A); batch 1 on `claude/2026-12-16-demo-panels`, stacked on `claude/2026-12-14-records` (Q042 A); DebugTools told now (Q043 A, REQ_Templates_W037). ← Q041 (A), Q042 (A), Q043 (A)
Affects: work queue cards; W037.

## D027 · 2026-12-16 01:46-02:10 ET · Sean Brennan
The demo navigator's control strip is layout L3 (mockups in the chat, 01:47-02:05): a shaded strip under a separator line, so plots never meet the controls; a status line centered at its top with room above and below; a progress bar (light grey, darker up to the current step, a dark tick between panels, a dot per step, black for steps played and the current one, a clear box on the current step's dot; a click jumps to the nearest step, Q049 A); the step/play trio centered, the panel buttons set apart from it; a small "- 1.0x +" row under Play, close to the strip's bottom; a bold cross at the bottom right. Symbols are icons drawn by the code (Q046 A), in Sean's order and meaning (his table, 01:27), words on hover; step symbols plainly smaller than panel symbols; thin pause bars. "Panel" stays the word (01:28). ← Q044 (B), Q045 (A with progress bar), Q046 (A), Q047 (S2 + played part dark + played steps black, clear box), Q048, Q049 (A), Q050, Q051 (A)
Why: readers of any language; one consistent place for each control; plots and subplots can never collide with buttons.
Affects: W034; fcn_Templates_demoPanels.

## D028 · 2026-12-16 02:10-02:20 ET · Sean Brennan
The demo menu is layout M2: title only (option MenuTitle, default "<RepoShortName> demos"); rows left-justified, "Demo <n>: <title> (<about how long>)", so the numbers read as names, not a required order; a green check (done) or grey "?" (not yet) at each row's left; done rows dark grey with no bold outline; the bold blue outline only for the next choice or the demo running; the running demo gets a blinking green run arrow; under a line, icon buttons: play all (a triangle, "1 -> N", always the whole range, Q053 A), start over (the circle-arrow symbol), and a bold cross at the bottom right; a bold status line, then the instructions on the lines below it. ← Q052 (changes), Q053 (A), Q054 (A)
Affects: W034; fcn_Templates_demoMenu.

## D029 · 2026-12-16 04:24-04:47 ET · Sean Brennan
Demo behaviour after Sean's on-screen review (T003 passed): the playing speed carries between all demos run from one menu session, back to 1.0x when the menu closes (Q056 A); the plot box is centered and fixed, and a demo's legend sits under it in centered rows (Q057 A; first "move the legend outside the axes", 04:24; then "the plot jumps after the first legend is added", 04:39; then centered, 04:40). ← Q056 (A), Q057 (A)
Affects: W034; fcn_Templates_demoPanels, fcn_Templates_demoMenu, the six demos.

## D030 · 2026-12-16 04:53-05:01 ET · Sean Brennan
The rest runs unattended tonight, then one merge and one release in the morning. Sean, 04:53: "Let's clear out all the remaining items in Unattended mode if possible ... After all this, we'll merge and release." Card #1: rewrite the DemoScripts rules and write all six explanation files (Q059 A). W036: both parts, bootstrap v1.6 and function template v1.2 (Q060 A), with Sean's note: "please keep a documented copy of how the Installer and script_demo file would need to be if libraries are needed. The template, now that it has no installed dependents, is no longer a great example. And so either a good example has to be kept and pointed to, or the documentation has to be exceptionally clear." So: a dependencies document with a pointer to Laps, plus a hidden test of a copy with dependencies.json = [DebugTools] (Q063 A). The release check installs DebugTools on demand inside its if 1==0 block (Q061 A). One merge, one release Templates_2026_12_16 (Q062 A), versions: template release v1.6, bootstrap v1.6, main demo v1.7, demo script v2.0, function template v1.2, new functions at v1.2 (Q064 A). Unanswered choices: Claude takes the recommended option, records it as Claude's, and stages a question (Q065 A). Messages: VertexSkeleton a note now (Sean: "I'm doing a test where it is running in another organizational account right now, and it is unclear if the message will be received. This is a good test."), receipts Done after the release, a kit request for its two template skills, a DebugTools note (Q066). ← Q059 (A), Q060 (A + note), Q061 (A), Q062 (A), Q063 (A), Q064 (A), Q065 (A), Q066 (all four)
Affects: W034, W035, W036, W037; a new kit request; README "Release notes".

## D031 · 2026-12-16 05:05-05:30 ET · Claude (unattended, Q065 A: Sean may reverse any of these)
Choices made in the unattended run with no answer from Sean:
1. The menu's play-all button shows its triangle as text ("▶ 1 → 6"), not a drawn icon: a MATLAB pushbutton cannot reliably show a picture and text together. Staged as Q067.
2. The explanation files' pictures are each demo's last panel, drawn from the demo's own drawing function into a fresh 6 x 4 inch figure at 300 dpi, legend under the plot (the buttons cannot be drawn in hidden runs).
3. The worked example of a repo with libraries lists DebugTools itself (as Sean's Q063 A said); it works (installed once), but the start-up line names it twice, so the document says real repos never list it.
4. The release check was run by Claude (all checks PASSED), so Sean's morning steps are only the merge and the release. To pass it: the menu test's sections each make their own test demos (the check runs each section as a separate test), and the code no longer names VertexSkeleton's original function as text (the check read it as a missing dependency).
Affects: W036, W040; script_test_fcn_Templates_demoMenu.m; Q067.

## D032 · 2026-12-16 12:38-13:01 ET · Sean Brennan asked; Claude chose the design (Sean may reverse at T004)
Sean, 12:38: "they have a demonstration that is animating something continuously in time. So the notion of steps is very unclear. During the animation process, there are definitely step locations that make sense to jump to and start the simulation from. [...] On the playback panel, where the slider is, at each of these vertical bar points, we can have that be a clickable location. But otherwise, in this second section, the animation plays smoothly. [...] The goal of this test is to show that there is an example that allows users to have continuous animations in time and yet still click into the animations for the user to either label or to jump to specific locations. [...] please go ahead and build it end to end."
Claude's design choices:
1. A continuous animation stays one panel with one step per frame (play, pause, speed and step buttons unchanged); the frames worth jumping to are a new optional panel field, `Marks`, drawn as blue ticks on the progress bar. A click within 8 pixels of a tick lands exactly on it, paused.
2. The progress bar draws no dot per step when they would sit closer than 5 pixels apart, so a long animation's bar is one smooth bar.
3. While playing, drawing time counts toward a step's Seconds (measured: the 181-frame animation took 37 s for 9 s of Seconds before this and the next point, 11 s after).
4. No legend in an animation's frames: building one costs about 60 ms (hidden run), several times the rest of a frame. A cache of the legend's placement was tried and reverted: it saved only about 11 ms, since any first read of a new legend builds it.
5. The example signal changes amplitude only where the wave crosses zero (whole half-cycles per segment; segment 3 at 0.75 Hz rather than 0.6), after two amplitude-ramp attempts left visible kinks.
6. The step buttons still move one frame in an animation (not mark to mark).
Affects: W041; fcn_Templates_demoPanels.m (Marks, pacing), its test (TEST 20014); DemoScripts/script_demo_Templates_slidingWindow.m; Documentation_Templates_DemoScripts.md rule 10; T004.
T004 passed 13:05 (Sean: "T004 passes"; 13:06 "Looks great! very well done, Claude."): the design stands as above.

## D033 · 2026-12-16 13:06 ET · Sean Brennan
"Let's merge and release now. Then please prep for shutdown / handoff" (said while Q068 was staged: VDCore's request W133, a bootstrap warning for cloud-synced folders). Read as Q068 A: Templates_2026_12_16 is released as it stands (W034-W036, W041); bootstrap v1.7 (W042) goes in the next release.
Affects: W040, W042; receipt to VDCore W133.

## D034 · 2026-12-22 (answered between 9:35 and 9:37 AM ET) · Sean Brennan
Clicked answers about the next release:
1. Q069: "C: Everything together": one release with the cloud-folder warning (W042), the navigator and menu fixes (W043, W044) and the optional zoom strip (W045). Claude had recommended leaving the strip for later; it needs a mockup round first, so this release takes longest.
2. Q070: "B: Read the local folder": Claude adapts PlotRoad's tested fixes from its local folder, read only, four files. The path is still to come (Q072).
3. Q071: "A: Use panel numbers": the seven example demos and the demo rules label narration "Panel 1 (goal):", "Panel 2 (setup):", "Panel 3:", matching the count at the top of the figure. This confirms here what Sean chose in PlotRoad.
Affects: W042-W045; the DemoScripts, their explanation files, Documentation_Templates_DemoScripts.md section 3 rule 4.

## D035 · 2026-12-22 (answered between 9:41 and 9:42 AM ET) · Sean Brennan
"Please run unattended if possible. Ask questions now should that help. We'll push all changes together into one merge when done." Then, by clicks and one typed path:
1. Q072: PlotRoad's repo folder, given by Sean in the chat (recorded in CLAUDE.local.md): read only, four files (demoPanels, demoMenu and their tests).
2. Q073: "A: Use VDClass's look": the zoom strip is built without a mockup round, at the plot's top-right corner, MATLAB's own toolbar hidden on that panel, off by default; Sean judges it in the on-screen test.
3. Q067: "A: Keep it as text": the menu's play-all button stays as it is.
4. Q074: "A: Include it": `.claude/settings.json` is committed as it stands, in its own commit.
5. Q075: "A: Yes, for these tests": the hidden tests may download DebugTools from its GitHub releases.
6. Q076: "A: Keep as is": a click within 8 pixels of a mark lands on it; that item of VDClass's request is declined, with the reason.
Affects: W042-W045; receipts to PlotRoad and VDClass.

## D036 · 2026-12-23 (answered between 1:29 and 1:30 AM ET) · Sean Brennan
Q078: "A: Replace, else list": a repo whose own code calls DebugTools first replaces those calls with MATLAB's own functions where practical; if it still needs DebugTools, it lists it in `dependencies.json`. Templates itself stays at `[]`. ← Q077 (unclear, replaced by Q078), Q078
Why, in Sean's words: "Our goal: use DebugTools when needed, but no more. A serious issue with including dependencies is that it makes it difficult to use AI agents by uploading a folder. This is typical behavior for students who are license-limited and thus cannot access, for example, Claude Code. Several students already asked if they could have dependency-free versions of codes. But if Templates is using DebugTools, then yes, we should add it as a dependency."
Checked by Claude: nothing in Templates' `Functions/` or `DemoScripts/` calls DebugTools; the main demo uses it only when it is there, or installs it for the release check.
Affects: W039, W047, W048; `Documents/Documentation_Templates_Dependencies.md` sections 1, 4 and 5; README "Dependencies" and "Updating an existing repo".

## D037 · 2026-12-24 02:20 ET · Sean Brennan
Q080: "Release now": the color bar fixes in the demo navigator go out as Templates_2026_12_24 (template v1.9), without waiting for other changes. ← Q080
Why: any repo that copies the current navigator gets the fault; PlotRoad asked for it in a release.
Affects: W051; README "Release notes"; the receipt to PlotRoad.

## D038 · 2026-12-24 02:28 ET · Sean Brennan
Q081: "A: Yes, for families": a family of related functions may use `fcn_<Repo>_<familyStem><Topic>`, with its test scripts named the same way; all other functions stay `fcn_<Repo>_<verbNoun>`. A family is three or more functions (Claude's limit, stated with the option, so that the rule can be checked). ← Q081, VDClass's request W060
Why: names that share a stem stay together in a folder listing and in tab completion; Templates' own demoPanels, demoMenu and demoIcon already do this.
Affects: W052, W053; README "/Functions folder"; the kit's skill `matlab-ivsg-style` MUST 1.

## D039 · 2026-12-24 (answered between 3:16 PM and 7:11 PM ET) · Sean Brennan
1. Q082: "A: With next code change": the repaired demo-player tests (cases 20017, 20018) and the README naming rule wait for the next code change; no merge or release now. ← Q082, requests AStar W015, Greedy W007, Dijkstra W008
2. Q083: "A: Yes, add room": in a figure shorter than 720 pixels, the demo player keeps the same room in pixels for a plot's own title as at 720; the usual size does not change. ← Q083
Claude's reading: the small layout change of Q083 does not itself count as that "next code change", since Sean chose both answers together.
Affects: W052, W054, W055; `Functions/fcn_Templates_demoPanels.m` and its test script.

## D040 · 2026-12-24 20:59 ET · Sean Brennan
"Let's merge to close out nearly all cards now." Release W052, W054 and W055 now, as Templates_2026_12_24b (template v1.10). Supersedes D039 item 1 (wait for the next code change).
In the same message: then check Dijkstra's remark on the release check (W056), look at the title room and color bars on screen (W058), investigate the figure size and the slower steps in hidden runs (W059, W060), send the kit the idea of a hook that refuses commits on `main` (W057), and test the cloud-folder warning with Sean's OneDrive "if the setup is clear" (W061).
Affects: W052, W054, W055, W056-W061.

## D041 · 2026-12-25 00:15 ET · Sean Brennan
"Let's mark W067 as done in Templates. There's nothing in that reply or in Kit's work that changes code or templates within Kit, so it's silly to leave that card open simply for a verification that, effectively, won't change anything in Templates." (Sean corrected the number right after: "W057".)
Why: a card that only waits to verify another repo's work, with no effect on Templates, is not open work here.
Affects: W057.

## D042 · 2026-12-28 08:04 ET · Sean Brennan
"A: GPSClass's form": the template's form for class files starts from the one GPSClass released; Claude drafts an example class and its test script from it, and Sean reviews it point by point.  ← Q084
Why: not stated by Sean. (The option's known weak point: the form is shaped by a single class.)
Affects: W062.

## D043 · 2026-12-28 08:04 ET · Sean Brennan
"B: Solid lines only": no dotted and no dashed lines in demos; lines are told apart by color, width or marker.  ← Q085
Why: not stated by Sean. It extends Sean's 2026-12-26 words, "Avoid dotted lines in demos" (request Kit W124).
Affects: W064: the closestPoint, slidingWindow, smoothSignal and measurePath demos, their explanation files and pictures.

## D044 · 2026-12-28 09:07 ET · Sean Brennan
"X- and Y-axis labels are usually capitalized, and units are in []. So, for example, Demo 5, Panel 5 would be: "Time [s]" and "Signal [V]". Since Templates is the exemplar, let's fix this minor detail throughout."  ← T008
Why: other repos copy the template's look.
Affects: W064: all seven demos, the test scripts' timing plots, rule 14 of the DemoScripts design file. The example function's own plot keeps "X" and "Y": the function takes any unit.

## D045 · 2026-12-28 11:08 ET · Sean Brennan
"I'm sure there's going to be additional items that come up, and we can add the class specification into that next release."  ← Q087
Meaning, as Claude reads it: Templates_2026_12_28 stays; the class form goes in the next template release that other changes call for, with no release of its own.
Why: "Template releases should be rare, as they impact every other repo." (Sean, 10:33)
Affects: W062, L013.
