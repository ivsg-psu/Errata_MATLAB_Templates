# Design: the DemoScripts folder

*Where a repo's demo scripts live, and why. Written so other repos (and, later, a kit skill) can follow it. Layout from `Documentation_Templates_template.md`.*

**Status:** BUILT in template v1.4 (in progress), 2026-12-06, Sean Brennan (drafted with Claude). The menu that runs the demos (section 4) is described in full in the next task.

## Review now

- Section 2, the rules for what goes in DemoScripts.
- Section 4 is a placeholder until the menu task is done.

## 1. What it is for

Many repos need scripts that show their functions at work: the scripts a repo's demo menu runs, or a longer worked example. Such a script has no home in the rest of the template:
- It is not a function, so it does not belong in `Functions/`.
- `Functions/` holds pairs: each `fcn_<Repo>_<verbNoun>.m` beside its `script_test_fcn_<Repo>_<verbNoun>.m`. A demo script has no pair.
- The root folder holds only the one main demo, `script_demo_<Repo>.m`, which a new user runs first.

So demo scripts go in their own folder, `DemoScripts/`, beside `Functions/` (Sean Brennan, 2026-12-06).

## 2. The rules

1. **Where:** `DemoScripts/` at the repo root, beside `Functions/`. No subfolders for now.
2. **On the path:** `'DemoScripts'` is listed in the demo's `repoSettings.ProjectFolders` (EDIT HERE), so its scripts can be run by name.
3. **Names:** `script_demo_<Repo>_<topic>.m`, where `<topic>` is lowerCamelCase and says what the demo shows (`script_demo_Templates_measurePath`). The short name `<Repo>` keeps names unique when several repos are on the path.
4. **What is in one:** one demo, on one topic, that a person can read top to bottom. Each script:
   - starts with a header: its name, what it shows, how to run it, the written-by line, and the line `% IVSG template: demo script v1.0 (YYYY-MM-DD)`;
   - has a REVISION HISTORY and a TO-DO, like every template file;
   - checks first that the repo is set up (one of the repo's functions is on the path), and if not, stops with an error that says to run `script_demo_<Repo>` first;
   - uses only the repo's functions and its installed libraries; it installs nothing and changes no path;
   - is split into `%%` sections, each with a short comment saying what it shows.
5. **Not tested like a function:** a demo script has no test-script pair. Whatever it shows that must stay correct is tested in the functions' own test scripts.
6. **Runs on its own or from the menu:** after the main demo has run once, each script can be typed by name. It also runs from the main demo's menu (section 4).
7. **What does not go here:** functions (even small helpers: those go in `Functions/` with their tests), test scripts, and the main demo itself.

## 3. The examples in this repo

| Script | Shows |
|---|---|
| `DemoScripts/script_demo_Templates_measurePath.m` | the length of a path, then the same path closed into a loop (figures 1 and 2) |
| `DemoScripts/script_demo_Templates_fastMode.m` | fast mode (`FigNum=-1`) gives the same answer, and the time it saves over 1000 calls |

## 4. The demo menu

*(To be written in the menu task.)* In short, for now: `script_demo_Templates` opens with a menu of the demo scripts, built from one EDIT HERE list (`demoList`: script name, title, about how long it takes) and run by `fcn_DebugTools_menuManageSelections`, as in VDClass's `script_demo_VD`. Under `matlab -batch` the menu is skipped.

## 5. Plan

1. The menu task: decide the details of the menu and write section 4.
2. Then a kit skill (or a section of skill `matlab-ivsg-style`) made from this file.

## Tests for the user

(none yet; the menu task will add steps for trying the menu)

## Open questions

### Question list

(none)

## Change log

- 2026-12-06 11:43, Sean Brennan: asked for a `DemoScripts` folder beside `Functions` (W009), with two example scripts, a menu like VDClass's, and a clear note of its purpose. Sean added `'DemoScripts'` to `ProjectFolders` himself. Claude chose this file as the notes' home: one file that a skill can later be made from. README "Directories" has one line pointing here.

## Sources

- VDClass, `script_demo_VD.m`, section "The demo menu" (read 2026-12-06).
- DebugTools, `fcn_DebugTools_menuManageSelections.m` (DebugTools_2026_12_05).
