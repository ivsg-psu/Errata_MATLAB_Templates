# Design: the DemoScripts folder

*Where a repo's demo scripts live, why, and how a demo shows its work. Written so other repos (and, later, a kit skill) can follow it. Layout from `Documentation_Templates_template.md`.*

**Status:** BUILT in template v1.4 (in progress), 2026-12-06, Sean Brennan (drafted with Claude). The menu that runs the demos is described in section 5 (W010, 2026-12-08).

## Review now

- Section 3, how a demo shows its work (Sean's rules of 2026-12-06 12:41), and the two examples that follow it (section 4).
- T001 below: try the demos from the menu.
- Section 5, the demo menu (new, 2026-12-08), and T002: try `s` and Enter in the menu.

## 1. What it is for

Many repos need scripts that show their functions at work: the scripts a repo's demo menu runs, or a longer worked example. Such a script has no home in the rest of the template:
- It is not a function, so it does not belong in `Functions/`.
- `Functions/` holds pairs: each `fcn_<Repo>_<verbNoun>.m` beside its `script_test_fcn_<Repo>_<verbNoun>.m`. A demo script has no pair.
- The root folder holds only the one main demo, `script_demo_<Repo>.m`, which a new user runs first.

So demo scripts go in their own folder, `DemoScripts/`, beside `Functions/` (Sean Brennan, 2026-12-06).

## 2. Where and what

1. **Where:** `DemoScripts/` at the repo root, beside `Functions/`. No subfolders for now.
2. **On the path:** `'DemoScripts'` is listed in the demo's `repoSettings.ProjectFolders` (EDIT HERE), so its scripts can be run by name.
3. **Names:** `script_demo_<Repo>_<topic>.m`, where `<topic>` is lowerCamelCase and says what the demo shows (`script_demo_Templates_measurePath`). The short name `<Repo>` keeps names unique when several repos are on the path.
4. **What is in one:** one demo, on one topic, that a person can read top to bottom. Each script:
   - starts with a header: its name, what it shows, how to run it, the written-by line, and the line `% IVSG template: demo script v1.0 (YYYY-MM-DD)`;
   - has a REVISION HISTORY and a TO-DO, like every template file;
   - checks first that the repo is set up (one of the repo's functions is on the path), and if not, stops with an error that says to run `script_demo_<Repo>` first;
   - uses only the repo's functions and its installed libraries; it installs nothing and changes no path;
   - is split into `%%` sections, one per step of section 3, each with a short comment;
   - may end with local functions (`fcn_INTERNAL_...`, after `%% Functions follow`) for its figure: the examples have three (section 4).
5. **Not tested like a function:** a demo script has no test-script pair. Whatever it shows that must stay correct is tested in the functions' own test scripts.
6. **Runs on its own or from the menu:** after the main demo has run once, each script can be typed by name. It also runs from the main demo's menu (section 5).
7. **What does not go here:** functions (even small helpers: those go in `Functions/` with their tests), test scripts, and the main demo itself.

## 3. How a demo shows its work

Standard practice for every demo (Sean Brennan, 2026-12-06 12:41). The two examples in section 4 follow it.

1. **The run command is echoed, and stays on screen.** After a demo, the user sees the one command that runs it outside the menu, for example:
   ```
   The previous demonstration can be run outside the menu via the following command:
       script_demo_Templates_measurePath
   ```
   It stays until the user presses a key or Enter, so the user knows which script ran. It points to the script; it does not repeat the script's details. A short sequence of commands that the demo is about may be echoed too.
2. **Little in the Command Window.** At most a third to half a page is shown after a demo. Apart from rule 1, a demo prints little or nothing: the user's attention belongs on the figure.
3. **One figure per demo, which narrates.** The figure's activity narrates the key steps of the script.
   - One figure only, preferably with no subplots, and never more than three or four.
   - Its name says the menu option (number or character) and what the demo shows: `Demo 1: measure a path, then close it into a loop`. The menu tells the demo its option (the variable `demoMenuChoice`); run on its own, the demo is named `Demo: ...`.
   - The title area (`title`, or `sgtitle` with subplots) is the main place for the narration text.
   - Running the demo again reuses its figure rather than opening another.
4. **The order of the narration:**
   1. **The goal**, stated clearly at the top of the title area. It stays there for the whole demo.
   2. **The setup and assumptions**, where there are any.
   3. **Each step**, with a visible change in the figure, and the aspects that matter labeled in a legend, text boxes, or both. The plot updates with the narration, so the user can tie each change to its words.
   4. **A summary**, which restates the goal and tells the user what to notice.
5. **Pace:** at least 2 seconds per step, so the user can read and take in each one (`secondsPerStep` at the top of each example).
6. **The end:** the final figure stays as long as the user wants, until a key press in the figure, a click, or the figure is closed. Where that does not suit (as under `matlab -batch`, with no one at the keyboard), a pause of at least 5 seconds.

## 4. The examples in this repo

| Script | Shows | Steps |
|---|---|---|
| `DemoScripts/script_demo_Templates_measurePath.m` | the length of a path, then the same path closed into a loop | goal; setup (4 points); each segment's length in turn; the distance along the path, `s`, at each point; the closing segment (`IsClosed=true`); summary |
| `DemoScripts/script_demo_Templates_fastMode.m` | fast mode (`FigNum=-1`) gives the same answer, in less time | goal; setup (one path, 1000 calls each way); the same answer both ways; time per call with checks on (a bar); time per call in fast mode (a second bar); summary |
| `DemoScripts/script_demo_Templates_findHalfway.m` | the point halfway along a path, by distance | goal; setup (4 points, segments of different lengths); `s` at each point; half the total, and the segment it falls in (highlighted); the point, by going the rest of the way along that segment (a star); a check, measuring both halves (two colors); summary |
| `DemoScripts/script_demo_Templates_resamplePath.m` | resampling a path to points evenly spaced along it | goal; setup (4 unevenly spaced points); `s` at each point; new points every 2 units of `s`, by interpolating x and y in `s`; a check: the straight gap across a corner is shorter (red); summary |
| `DemoScripts/script_demo_Templates_smoothSignal.m` | smoothing a noisy signal with a moving average | goal; setup (the true signal, dashed); noisy measurements; one window of 7 points and its average (shaded, a star); the moving average; the RMS error before and after (a text box); summary |
| `DemoScripts/script_demo_Templates_closestPoint.m` | the point on a path closest to a given point | goal; setup (the path and the point Q); each segment's closest point and its distance, one segment per step (dotted); the nearest of them (red, a star); how far along the path it is (green); summary |

Both call the function without `FigNum`, so the function draws no figure of its own: the demo's one figure does the showing. Their three local functions, copied as they are into a new demo:
- `fcn_INTERNAL_openDemoFigure(figureTag, figureName)`: opens the demo's figure, or clears and reuses it if open.
- `fcn_INTERNAL_narrate(demoAxes, goalText, stepLines, secondsToShow)`: puts the goal and this step's lines in the title, then pauses.
- `fcn_INTERNAL_waitForUser(demoFigure)`: waits for a key press, click or close; under `matlab -batch` or with a hidden figure, 5 s.

## 5. The demo menu

The main demo, `script_demo_<Repo>.m`, ends with a menu of the demo scripts, in the Command Window, as in VDClass's `script_demo_VD`. It is run by `fcn_DebugTools_menuManageSelections` (DebugTools 2026_12_07b or later for items 5 and 6).

1. **One list, in one place:** the EDIT HERE cell array `demoList`, one row per demo: the script's name (in `DemoScripts/`), its title, and about how long it takes (`'about 15 s'`). A new demo is one new row; nothing else changes. A second EDIT HERE line, `flagShowDemoMenu = true;`, set to `false`, skips the menu (to only install).
2. **What the user sees:** one numbered line per demo, `<title> (<about how long>)`, then `s` (start over) and `q` (quit). The user types a number and presses Enter. A demo already shown is marked "shown".
3. **What choosing a demo does** (the line's `FunctionSubmission`, built from `demoList`):
   1. sets `demoMenuChoice` in the base workspace to the option's character, so the demo names its figure `Demo <n>: ...` (section 3, rule 3);
   2. runs the script in the base workspace, so its results stay there afterward;
   3. marks the line "shown";
   4. echoes the one command that runs the demo outside the menu, and waits for a key (section 3, rule 1).
   The text passes through `sprintf` inside the menu, so it holds no `%` or `\`.
4. **`s` and `q`:** `s` clears the "shown" marks; `q` leaves the menu.
5. **Nothing is submitted:** every line has `IsSubmit = false`, so no choice asks "Do you really want to submit this?" (before DebugTools 2026_12_07b, `s` always did; Templates W011). Enter alone runs the first demo not yet shown; once every demo has been shown, Enter picks `q` (`IsDefaultWhenDone = true` on that line).
6. **No one at the keyboard:** under `matlab -batch` the menu is skipped with one line saying so, unless a test lists the answers first: `setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','3|q')` runs demo 3, then quits. With scripted answers the menu does not clear the screen or wait, and does not read or write its memory file. The test clears the list afterward: `setenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES','')`.
7. **Memory:** the menu keeps the "shown" marks between runs in `Data/answersSoFar_<Repo>_demo.mat`, which `.gitignore` keeps out of git (`Data/answersSoFar_*.mat`).
8. **Tested by** (Claude's hidden test, `Project_Templates\scratch\claudeRun_testDemoScriptsTemplates.m`): each menu line's exact text run as the menu runs it (case 3); the real menu driven by scripted answers, `s|3|q` (no "really submit?", demo 3 runs and echoes its command) and every demo then Enter (Enter quits), leaving the memory file as it was (case 5).

To copy the menu into another repo: copy the section "The demo menu" of `script_demo_Templates.m` as it is, then change only `demoList` and the `AssignmentString` (`'<Repo>_demo'`).

## 6. Plan

1. ~~W010: decide the details of the menu and write section 5, after DebugTools' answer to W011.~~ Done 2026-12-08 (section 5); closes when Sean has tried it (T002).
2. Then a kit skill (or a section of skill `matlab-ivsg-style`) made from this file.
3. If many repos copy the three local functions of section 4, move them into DebugTools as functions with tests.

## Tests for the user

T001. Try the demos from the menu, and judge the pacing and the narration (demo 3, findHalfway, was added after this step was written: try it the same way). In MATLAB, from the repo root:
```matlab
close all; clear functions; clc
script_demo_Templates
```
Choose 1, read the figure to the end, press a key in the figure; read the Command Window, press a key; then choose 2 and do the same; then q.
- (A) Each demo opens one figure, named "Demo 1: ..." or "Demo 2: ...", whose title states the goal and then narrates each step as the plot changes.
- (B) Each step stays long enough to read (at least 2 s).
- (C) After each demo, the Command Window shows only the run command, until a key is pressed.
- (D) ~~Known, not a bug here: choosing s before both demos are shown asks "Do you really want to submit this?" (DebugTools, W011).~~ Fixed 2026-12-08: see T002.

(Sean, 2026-12-06 12:50, demo 3: "demo works. Very simple and clear also." Demos 1, 2 and 4 to 6 not yet reported.)
(Sean, 2026-12-06 13:53, after demos 4 to 6: "This example looks great!")

T002. The menu's keys, as a person meets them (section 5). Claude's hidden test already checks that `s` asks nothing and that Enter quits once all are shown; this step is for how it feels. In MATLAB, from the repo root:
```matlab
close all; clear functions; clc
script_demo_Templates
```
Type s and Enter before any demo is shown; then choose 3 and finish it; then press Enter alone; then q if the menu is still open.
- (A) `s` starts over at once, with no "Do you really want to submit this?".
- (B) Enter alone, with some demos not yet shown, runs the first demo not yet shown (DebugTools' default; Claude did not change it). Does that suit a demo menu?
- (C) The menu's lines and marks read clearly.

## Open questions

### Question list

(none)

## Change log

- 2026-12-06 11:43, Sean Brennan: asked for a `DemoScripts` folder beside `Functions` (W009), with two example scripts, a menu like VDClass's, and a clear note of its purpose. Sean added `'DemoScripts'` to `ProjectFolders` himself. Claude chose this file as the notes' home: one file that a skill can later be made from. README "Directories" has one line pointing here.
- 2026-12-06 12:41, Sean Brennan: the demo examples are to be exemplars that other repos follow; his rules for echoing the run command, the Command Window, the one narrating figure, its order, pace and end are section 3 (W012). Claude rewrote both examples to follow them, added section 3, and renumbered: the examples are now section 4, the menu section 5, the plan section 6.
- 2026-12-08, Claude (Sean offline, L006): DebugTools 2026_12_07b carries both W011 changes (`IsSubmit`/`IsDefaultWhenDone`, scripted answers). The demo menu now uses them, and section 5 is written (W010). Choices Claude made without asking: no line submits; Enter picks `q` once all demos are shown; under `-batch` the menu runs only when answers are scripted. T002 added.

## Sources

- VDClass, `script_demo_VD.m`, section "The demo menu" (read 2026-12-06).
- DebugTools, `fcn_DebugTools_menuManageSelections.m` (DebugTools_2026_12_05; its header re-read in DebugTools_2026_12_07b on 2026-12-08 for `IsSubmit`, `IsDefaultWhenDone` and `MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES`).
