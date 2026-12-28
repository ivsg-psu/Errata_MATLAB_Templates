# Design: the DemoScripts folder

*Where a repo's demo scripts live, why, how a demo shows its work, how the menu runs them, and how each demo is explained. Written so other repos (and, later, a kit skill) can follow it. Layout from `Documentation_Templates_template.md`.*

**Status:** BUILT. The folder came in template v1.4 (released in Templates_2026_12_12), 2026-12-06, Sean Brennan (drafted with Claude). Template v1.6 (2026-12-16, release Templates_2026_12_16) changed how a demo shows its work: every demo plays as panels through `fcn_Templates_demoPanels`, chosen from a figure menu, `fcn_Templates_demoMenu`, and has an explanation file (W034, from VertexSkeleton's request W026; D023, D024, D027-D030). Template v1.7 (2026-12-22, release Templates_2026_12_22) labels narration by panel number, lets the menu stop a running demo, and adds smooth frames, kept tiles and zoom controls (W043-W045, from PlotRoad's and VDClass's requests; D034, D035).

## Review now

- Nothing waiting: T008 passed (2026-12-28 09:07; results in the Change log).
- New in this file for v1.7: section 3, rules 1, 3, 4 and 10, and the new rules 11 and 12.
- New in this file for v1.11 (2026-12-28, release Templates_2026_12_28): section 3, rules 13 (solid lines only) and 14 (a unit on every number).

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
   - starts with a header: its name, what it shows, how to run it (by name, and with `demoStartPanel`), the written-by line, and the line `% IVSG template: demo script v2.2 (YYYY-MM-DD)`;
   - has a REVISION HISTORY and a TO-DO, like every template file;
   - checks first that the repo is set up (the repo's function and `fcn_<Repo>_demoPanels` are on the path), and if not, stops with an error that says to run `script_demo_<Repo>` first;
   - uses only the repo's functions and its installed libraries; it installs nothing and changes no path;
   - is in four `%%` sections, in this order: settings; the goal and the panel to start at; **the work** (every result the panels show, computed first); **the panels** (one per step of the story), then one line that plays them;
   - ends with local functions (`fcn_INTERNAL_...`, after `%% Functions follow`): `fcn_INTERNAL_makePanel` and `fcn_INTERNAL_drawScene` in every example, and others its figure needs (section 4).
5. **Not tested like a function:** a demo script has no test-script pair. Whatever it shows that must stay correct is tested in the functions' own test scripts; Claude's hidden test plays every demo and steps through every panel (section 7).
6. **Runs on its own or from the menu:** after the main demo has run once, each script can be typed by name. It also runs from the main demo's menu (section 5).
7. **Explained in its own file:** every demo has `Documents/Documentation_<Repo>_DemoExplanation_<topic>.md` (section 6).
8. **What does not go here:** functions (even small helpers: those go in `Functions/` with their tests), test scripts, and the main demo itself.

## 3. How a demo shows its work

Standard practice for every demo. Sean's rules of 2026-12-06 12:41 still hold (the goal first, one figure that narrates, little in the Command Window); since template v1.6 the figure is a list of panels played by `fcn_Templates_demoPanels` (D023, D027-D029).

1. **One figure, a list of panels.** A panel is one step of the story: the goal, the setup, each step, the summary. A panel may have several steps of its own (an animation's frames; a step per segment). Each panel's drawing function draws the whole scene **up to that panel, from scratch**, so the reader can step back and forward and any panel can be shown again. In the examples, one function, `fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex)`, draws every stage; each panel passes its stage. Every step gets the plot as new: MATLAB's default limits, scales, ticks, labels and colours, no title (VDClass W112). So each step sets the limits and labels it needs, and never has to undo another step's.
2. **The results come first.** The script computes every result before it builds the panels, so the panels only draw, the results stay in the base workspace afterward, and a slow step happens once, before the figure (it says so first if it takes more than about 2 seconds; rule 8).
3. **The figure's layout is the navigator's** (layout L3, D027), the same in every repo:
   - at the top, the goal in bold with "Panel 3 of 6, step 1 of 3", then the panel's narration lines;
   - in the middle, the plot, its box centered and fixed, so it never moves between panels; a demo calls `legend(demoAxes)` and the navigator puts the legend under the plot, centered, in as few rows as fit (D029), with smaller text when there are more than about three rows; a step may give the plot a title of its own, `title(demoAxes, ...)`;
   - at the bottom, under a dark line, a shaded control strip: a status line; a progress bar (a dot per step, a tick between panels, darker up to the current step, a clear box on it; a click jumps to that step); centered under the plot, back one step, Play / Pause (framed, the main button), forward one step, with back one panel and forward one panel set apart; under Play, small slower and faster buttons beside the speed (1.0x); Close (a bold cross) at the bottom right. Icons are drawn by `fcn_Templates_demoIcon`, the same on every computer; hovering over a button shows its words. Keys do the same: arrows step and change panel, space plays or pauses, minus and plus change speed, q or Escape closes.
   - The figure is named for the menu option (`Demo 1: ...`; run on its own, `Demo: ...`), and a rerun reuses it.
4. **The order of the narration, labeled by panel number.** Each panel's first line starts with its number as the navigator counts it, so the narration and "Panel 3 of 6" agree: "Panel 1 (goal): ...", "Panel 2 (setup): ...", "Panel 3: ...", "Panel 6 (summary): ..." (D034). The word "step" is kept for the steps within one panel.
   1. **The goal**, in the bold top line for the whole demo, and as the first panel's narration.
   2. **The setup and assumptions**, where there are any, as the second panel.
   3. **Each step of the story**, one panel each, with a visible change in the plot, labeled in the legend, text boxes or both. Narration lines that belong to one step of a panel come from the drawing function (its `stepLines`).
   4. **A summary**, which restates the result and tells the reader what to notice. Its last line says how to end: "Press the × button (or q) to end the demo; the arrow keys step back and forward through it."
5. **Pace:** each panel says how long a step shows (`secondsPerStep`, 2 s in the examples; an animation's frames may be shorter: smoothSignal's are 0.25 s). There is no minimum (Q032 C): the reader can slow down, pause or step.
6. **The end:** the demo plays through once and waits on its last panel until the reader closes it. Under `matlab -batch` or with a hidden figure it plays through once without pausing and returns, leaving the figure open for a test.
7. **Start anywhere:** a reader, or an explanation file, sets `demoStartPanel` before running the script; the script passes it on and clears it.
8. **Long steps say so** (Sean, 2026-12-07, via the kit's request W018). Before a step that may take more than about 2 seconds, the demo says what it is doing and about how long (one printed line, since the work comes before the figure); a long loop shows its progress. A waitbar is made with `'Visible','off'` when `usejava('desktop')` is false; dialogs are never used there. The menu says about how long each demo takes (section 5).
9. **Speed carries over:** a speed set in one demo carries to the next demo run from the same menu; a demo run on its own starts at 1.0x (D029).
10. **Continuous animations** (something moving smoothly in time, a simulation played back; W041, D032). The animation is one panel with many steps, so play, pause, speed and the step buttons work as everywhere else. **Smooth at every speed:** give the panel a `FrameFcn`, `frameLines = FrameFcn(demoAxes, stepIndex, fraction)`; while playing, the navigator calls it again and again between one step and the next, with how far its clock has gone (0 to 1). It only moves what moves (limits, a marker's data), and draws nothing new. Without it each step is one still picture, so slow speeds jump (PlotRoad: scored 2 of 10 at 0.25x without, 7 with). The steps can then be further apart in time. The steps worth jumping to (an event, a change) go in the panel's `Marks` field: each shows as a blue tick on the progress bar, and a click within 8 pixels of one lands exactly on it, paused. When the steps would sit closer than 5 pixels on the bar, the bar shows no dot per step, just a smooth bar. Keep each frame quick: while playing, the navigator counts drawing time toward `Seconds`, so a frame that draws in less than `Seconds` keeps the pace. **Draw no legend in an animation's frames**: building one costs about 60 ms (hidden run), several times the rest of a frame; label things in the plot and give the legend in a still panel before it. Example: `script_demo_Templates_slidingWindow`.
    - **Zoom controls, off by default** (Sean, 2026-12-17: most demos have no animation): `AnimationControls = true` on the animation's panel shows a small zoom out, the zoom, and zoom in at the plot's top right corner, and takes MATLAB's own toolbar off that plot. The zoom is kept from frame to frame, also one made with the mouse, and ends with the panel. It works on the main axes, not on tiles.
    - **A panel's own controls** (check boxes, buttons) go inside the plot, along its bottom: each a `uicontrol` of the figure, made once, with the Tag `'demoPanels_panelControl'`. They are deleted when the panel changes. To have the step drawn again after a click: `redrawStep = getappdata(gcbf, 'demoPanelsRedraw'); redrawStep();`.
11. **Tiles and maps.** A step that needs several plots, or a map, hides `demoAxes` and makes its own axes in the figure. Tagged `'demoPanels_tile'`, they are deleted before every step; map axes (`geoaxes`) too. Tagged `'demoPanels_panelTile'`, they are kept through one panel and deleted when it changes: an animation makes its map once and then only moves what moves.
12. **Making an animation fast, above all on a map** (PlotRoad's measurements, hidden runs, R2025b: 79 to 42 ms a frame). In this order:
    1. Frames by the clock first (rule 10).
    2. Then measure the parts of one frame: each view alone, each object alone.
    3. Change one thing at a time, and keep only what saves 10% or more.
    4. What helped there: link the legend to a stand-in, `scatter(ax, NaN, NaN, ...)`, not to a plot that grows (15 to 28 ms); read `geolimits` once, not every frame (22 ms); move the map's camera along the route once before playing, behind a waitbar, so its tiles are loaded (jumps of 0.6 to 1.8 s).
    5. What did not help there: hiding axes toolbars, turning off interactions, legend `AutoUpdate` off, `drawnow limitrate`.
    6. Time a long run, not just the first frames: something left behind at each step shows only later (the navigator's test case 90004).

13. **Solid lines only** (Sean, 2026-12-26 and 2026-12-28; W064, D043): no dotted and no dashed lines in a demo. Lines are told apart by color, width or a marker. Where two lines run over each other, the lower one is wide and the upper one narrow, so both show (smoothSignal, slidingWindow).
14. **A unit on every axis and on every number** (Sean, 2026-12-26; W064), in the plot, the legend and the narration: "s = 5 m", "(3 m, 4 m)". **Axis labels** start with a capital letter and give the unit in square brackets: "Time [s]", "Signal [V]", "X [m]" (Sean, 2026-12-28, T008); the plots of the test scripts too. Counts and fractions have none. The unit is the example's own choice; the functions still take any unit. The demo's script and its explanation file say so in one line.

## 4. The examples in this repo

| Script | Shows | Panels (steps) | Explanation |
|---|---|---|---|
| `script_demo_Templates_measurePath.m` | the length of a path, then the same path closed into a loop | goal; setup; each segment's length (3 steps); s at each point; the closing segment; summary | `Documentation_Templates_DemoExplanation_measurePath.md` |
| `script_demo_Templates_fastMode.m` | fast mode (`FigNum=-1`) gives the same answer, in less time | goal; setup; same answer; time with checks on; time in fast mode; summary | `..._DemoExplanation_fastMode.md` |
| `script_demo_Templates_findHalfway.m` | the point halfway along a path, by distance | goal; setup; s at each point; the segment holding half; the point; a check of both halves; summary | `..._DemoExplanation_findHalfway.md` |
| `script_demo_Templates_resamplePath.m` | resampling a path to points evenly spaced along it | goal; setup; s at each point; the new points; the shorter straight gaps; summary | `..._DemoExplanation_resamplePath.md` |
| `script_demo_Templates_smoothSignal.m` | smoothing a noisy signal with a moving average | goal; setup; measurements; one window; the window sliding (an animation, 21 frames); the error; summary | `..._DemoExplanation_smoothSignal.md` |
| `script_demo_Templates_closestPoint.m` | the point on a path closest to a given point | goal; setup; each segment's closest point (3 steps); the nearest; its distance along the path; summary | `..._DemoExplanation_closestPoint.md` |
| `script_demo_Templates_slidingWindow.m` | a continuous animation a reader can jump into (rule 10) | setup: the whole signal; a window sliding along it (91 steps, 4 marks, smooth frames between, zoom controls); summary: amplitude and frequency over time | `..._DemoExplanation_slidingWindow.md` |

The local functions every example has, copied as they are into a new demo:
- `fcn_INTERNAL_makePanel(lines, numSteps, secondsPerStep, drawFunction)`: one panel, with the fields the navigator reads (`Lines`, `Nsteps`, `Seconds`, `DrawFcn`). A demo with an animation adds inputs for the optional fields `Marks`, `FrameFcn` and `AnimationControls` (slidingWindow).
- `fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex)`: the demo's own drawing, up to a stage, into cleared axes; returns `stepLines`.
- In the path demos, `fcn_INTERNAL_labelPoints(demoAxes, pathXY)`: point names outside each corner, so no name sits on the path line.

## 5. The demo menu

The main demo, `script_demo_<Repo>.m`, ends with a menu of the demo scripts, in its own figure, made by `fcn_Templates_demoMenu` (this repo's own code, no DebugTools; layout M2, D024, D028).

1. **One list, in one place:** the EDIT HERE cell array `demoList`, one row per demo: the script's name (in `DemoScripts/`), its title, and about how long it takes (`'about 15 s'`). A new demo is one new row; nothing else changes. A second EDIT HERE line, `flagShowDemoMenu = true;`, set to `false`, skips the menu (to only install).
2. **What the reader sees:** the title, `<RepoShortName> demos`; one row per demo, left-justified, "Demo <n>: <title> (<about how long>)", so the numbers read as names, not an order the demos must follow; at each row's left, a green check once shown or a grey "?" before. Done rows are dark grey. A bold blue outline marks the next demo, or the one running, which also gets a blinking green run arrow. Under a dark line: play all (a triangle and "1 → N", always the whole list; it skips demos already shown), start over (the circle-arrow icon), and Close (a bold cross) at the bottom right. Then a bold status line, and the instructions on the lines below it.
3. **What choosing a demo does:** sets `demoMenuChoice` in the base workspace to the demo's number (the demo names its figure `Demo <n>: ...`); runs the script in the base workspace, so its results stay there; marks it shown; prints the one command that runs it outside the menu. The menu runs each demo from its own waiting loop, never inside a button's callback, so a demo that waits for its figure never runs inside the menu's callback. A demo that stops with an error prints the error, and the menu goes on. A demo's figure opens beside the menu, not over it. **The menu's Close always works:** while a demo runs, Close (or q, Escape, or the menu window's own x) closes that demo's figure, runs no further demo, and closes the menu; closing only the demo's figure goes on as before (PlotRoad W026).
4. **Keys:** a demo's number runs it; Enter runs the next demo not yet shown (once all are shown, Enter closes the menu); a plays all not yet shown; s starts over; q or Escape closes. Enter again and again leads the reader through every demo (Sean, T002).
5. **No one at the keyboard:** under `matlab -batch` the menu is skipped with one line saying so, unless a test lists the answers first: `setenv('MATLABFLAG_TEMPLATES_DEMO_MENU_RESPONSES','3|q')` runs demo 3, then closes (`''` between two bars is Enter). Answers given that way never read or write the memory file. The test clears the list afterward.
6. **Memory:** the menu keeps the shown marks between runs in `Data/answersSoFar_<Repo>_demo.mat` (by script name), which `.gitignore` keeps out of git (`Data/answersSoFar_*.mat`). A file left by the old DebugTools menu is read as no marks, with no warning, and rewritten at the first change.

To copy the menu into another repo: copy `fcn_Templates_demoMenu.m`, `fcn_Templates_demoPanels.m` and `fcn_Templates_demoIcon.m` with their test scripts into `Functions/`, renamed `fcn_<Repo>_...` (with their error IDs and debug flags renamed too, so copies in two repos never shadow each other; Q029 A), and the section "The demo menu" of `script_demo_Templates.m`; then change only `demoList`.

## 6. The explanation file of a demo

Every demo has one (Sean, Q034 B): `Documents/Documentation_<Repo>_DemoExplanation_<topic>.md`, where `<topic>` is the demo's own topic (`measurePath`). It is written for a reader who has just watched the demo, or is about to, and cites its panels by number, as the figure shows them ("Panel 3 of 6").

1. **The title:** `# Demo: <what it shows>`, then one line: the script and the function(s) it shows.
2. **How to run it:** the one command, and how to open it at a panel (`demoStartPanel = 3; script_demo_<Repo>_<topic>`).
3. **Panel by panel:** a table, one row per panel: its number, what it shows, and what to notice.
4. **The idea:** the method in plain words, with the few lines of code that do it (the call to the repo's function as a student would type it).
5. **One picture:** the demo's last panel (its summary), from `Images/`, named after its use: `DemoExplanation_<topic>_lastPanel.png` (VDClass's rule, W035), linked as `../Images/DemoExplanation_<topic>_lastPanel.png`. Made by Claude's hidden test from the plot only (the buttons are not drawn in hidden runs), 6 x 4 inches at 300 dpi (the kit's rule for pictures in documents).
6. **Try this:** one or two changes a reader can make to the script to see something new.
7. **Where it is tested:** the function's test script.

## 7. How Claude checks the demos (hidden)

Run with `matlab -batch "<script>" -noFigureWindows -sd "<Project_Templates>\scratch"`:
- `claudeRun_testPanelDemosTemplates`: every demo prints nothing, opens one figure, plays to its last panel, ends on the summary and closing line, labels every panel with its number, keeps point labels off the path line, redraws every step going backwards and from scratch in a fresh figure, keeps the plot box fixed at every step, clears `demoStartPanel`, reuses its figure; Code Analyzer 0 messages.
- `claudeRun_testDemoScriptsTemplates`: the main demo; the figure menu driven by answers given in advance (every demo by number; start over, a demo, then Enter through the rest and Enter closes); the memory file left alone; no call to the DebugTools menu.
- `claudeRun_testDemoPanelsTemplates`, `claudeRun_testDemoMenuTemplates`, `claudeRun_testDemoIconTemplates`: the three functions' own test scripts, with only `Functions/` on the path.

## 8. Plan

1. ~~W010: the menu (section 5).~~ Done 2026-12-08; replaced by the figure menu in v1.6.
2. ~~W034: panels, the figure menu, explanation files.~~ Done 2026-12-16 (release Templates_2026_12_16).
3. A kit skill (or a section of skill `matlab-ivsg-style`) made from this file: requested from the kit with the v1.6 release (D030).
4. If the demo helpers grow into a small self-contained set, move them to their own repo (for example DemoHelper; Sean, Q026), installed through `dependencies.json`.

## Tests for the user

(none open: T008 passed 2026-12-28; see the Change log)

## Open questions

### Question list

(none)

## Change log

- 2026-12-06 11:43, Sean Brennan: asked for a `DemoScripts` folder beside `Functions` (W009), with two example scripts, a menu like VDClass's, and a clear note of its purpose. Sean added `'DemoScripts'` to `ProjectFolders` himself. Claude chose this file as the notes' home: one file that a skill can later be made from. README "Directories" has one line pointing here.
- 2026-12-06 12:41, Sean Brennan: the demo examples are to be exemplars that other repos follow; his rules for echoing the run command, the Command Window, the one narrating figure, its order, pace and end are section 3 (W012). Claude rewrote both examples to follow them, added section 3, and renumbered: the examples are now section 4, the menu section 5, the plan section 6.
- 2026-12-08, Claude (Sean offline, L006): DebugTools 2026_12_07b carries both W011 changes (`IsSubmit`/`IsDefaultWhenDone`, scripted answers). The demo menu now uses them, and section 5 is written (W010). Choices Claude made without asking: no line submits; Enter picks `q` once all demos are shown; under `-batch` the menu runs only when answers are scripted. T002 added.
- 2026-12-08 04:40, Sean Brennan, tests for the user:
  - T001 (try the demos from the menu; judge pacing and narration; checks: one figure per demo named "Demo <n>: ...", narrating title, at least 2 s per step, only the run command echoed). Earlier notes: demo 3, 2026-12-06 12:50, "demo works. Very simple and clear also."; demos 4 to 6, 13:53, "This example looks great!". Result: "T001: pass - looks fine, good examples". (Its item D, "s asks really submit?", was fixed by W011 and retested as T002.)
  - T002 (the menu's `s` and Enter: `s` with no demo shown; then demo 3; then Enter alone). Result: "T002: s -work well. Good for a demo (encourages user to go through everything)": `s` asks nothing, and Enter running the first demo not yet shown suits a demo menu, so it stays as DebugTools' default.
- 2026-12-10 22:51, Claude (W024, from PlotRoad's request W019; Sean's choice there, PlotRoad Q016): rule 6 of section 3 changed: a key press or click at the end now closes the figure, and the closing line says so. All six examples' `fcn_INTERNAL_waitForUser` changed to match; hidden runs unchanged.
- 2026-12-16 00:03-05:01, Sean Brennan (W034, from VertexSkeleton's request W026; D022-D030): every demo plays as panels through `fcn_Templates_demoPanels` (from VertexSkeleton's navigator); a figure menu, `fcn_Templates_demoMenu`, in this repo's own code replaces `fcn_DebugTools_menuManageSelections`; drawn icons, `fcn_Templates_demoIcon`; an explanation file per demo. The layouts were fixed by mockups first (L009): control strip L3 (D027) and menu M2 (D028). T003, Sean's on-screen review, in rounds:
  - 01:20 Play/Pause too plain: framed with a thick border. 01:27 standard media symbols in Sean's order, words on hover ("Many users are non-native English speakers"); 01:30 step symbols plainly smaller than panel symbols.
  - 01:46-02:20 mockups: the strip (status line, progress bar, the trio centered, panel buttons set apart, speed row under Play, Close bottom right) and the menu (rows "Demo <n>:", checks and "?", the run arrow, icon buttons, status then instructions).
  - 03:58 "Progress bar squeezed too close to the play/advance buttons": the strip went from 150 to 170 pixels. 04:00 "Demo menu overall ran well."
  - 04:24 legends moved outside the axes; the speed carries between menu demos (Q056 A). 04:39-04:40 the plot jumped when the first legend appeared, and sat off to the left: the plot box is now centered and fixed, the legend under it (Q057 A). 04:47 "Works great."
  - Result: T003 passed.
- 2026-12-16, Claude (unattended, D030): this file rewritten to match the approved code: sections 2 to 7 updated or new (the explanation file, section 6; Claude's hidden checks, section 7).
- 2026-12-16 12:38, Sean Brennan (W041, D032): another repo has a demo that animates continuously in time, where steps mean little but some moments are worth jumping to. Asked for an exemplar: a sine wave whose amplitude and frequency change at a few moments, a window sliding smoothly along it, the changes clickable on the progress bar, then amplitude and frequency against time. Claude added the panel field `Marks` to the navigator (blue ticks; a click near one lands on it; no per-step dots when they would crowd), counted drawing time toward `Seconds`, and wrote `script_demo_Templates_slidingWindow` with its explanation file. Rule 10 of section 3 is new. Measured on the way (hidden): a frame with a legend took about 95 ms to draw, without one about 45 ms; the 181-frame animation played in 11 s against 9 s of `Seconds` (it took 37 s before).
- 2026-12-22, Sean Brennan (D034, D035; W043-W045), built unattended by Claude from PlotRoad's requests W024, W026, W027, W032, W035 and VDClass's W112: labels by panel number; the menu's Close; frames by the clock, panel tiles, map tiles; a clean plot at each step; zoom controls with the look Sean settled in VDClass. Declined: a click near a mark still lands on it (Sean, Q076 A). Found on the way: hiding MATLAB's toolbar at each step made every step slower than the last (50 ms to 1.6 s over 180 steps); fixed, and kept as test case 90004. Demo 7 has 91 steps, was 181, since frames between steps now make it smooth.
- 2026-12-22 10:40, Sean Brennan, T005 (the v1.7 navigator and menu, on screen), passed:
  - The menu's Close during demo 1 of Play all stops everything: "Confirmed."
  - Demo 7, panel 2, with Play, Pause and 0.25x: "Confirmed. Smooth, buttons do not blank."
  - The zoom controls' place and look: "Confirmed. Looks good".
- 2026-12-28, Sean Brennan (W064, from the kit's request W124; D043): rules 13 and 14 of section 3. "Avoid dotted lines in demos", units on x and y (both 2026-12-26, about another repo's demo), and "Solid lines only" (Q085 B). Claude changed the seven demos, their explanation files and pictures: paths in meters, signals in volts (Claude's choice of units).
- 2026-12-28 09:07, Sean Brennan, T008 (solid lines and units, on screen), passed:
  - Demo 1, the orange closing segment against the blue path: "Yes, very easily differentiated". Demo 5, the red average over the wide gray signal: "Yes". Demo 7, purple changes, blue amplitude, orange frequency: "Yes, clearly".
  - The units: "Yes. X- and Y-axis labels are usually capitalized, and units are in []. So, for example, Demo 5, Panel 5 would be: "Time [s]" and "Signal [V]". Since Templates is the exemplar, let's fix this minor detail throughout." Done in all seven demos and the test scripts' timing plots; rule 14 says so.

## Sources

- VDClass, `script_demo_VD.m`, section "The demo menu" (read 2026-12-06).
- DebugTools, `fcn_DebugTools_menuManageSelections.m` (DebugTools_2026_12_05 and 2026_12_07b), for the menu of template v1.4 and v1.5.
- VertexSkeleton, `fcn_VSkel_demoPanels.m` and its test script (copies in its scratch folder, read 2026-12-16 00:03 with Sean's approval, D022), the start of `fcn_Templates_demoPanels`.
