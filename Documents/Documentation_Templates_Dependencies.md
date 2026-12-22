# Design: a repo's dependencies, and how the template installs them

*How a repo made from this template says which libraries it needs, and what its demo script and Installer/ folder do with that list. Kept because this template itself now needs no library, so it no longer shows the install at work (Sean Brennan, 2026-12-16, Q060: "either a good example has to be kept and pointed to, or the documentation has to be exceptionally clear"). Layout from `Documentation_Templates_template.md`.*

**Status:** BUILT in template v1.6 (bootstrap v1.6, release Templates_2026_12_16), 2026-12-16, Sean Brennan (drafted with Claude; W036, D024, D030). Bootstrap v1.7 (2026-12-22, W042) adds the check of where the repo is; the install is unchanged.

## Review now

- Nothing waiting. The worked example in section 4 is checked by a hidden test (section 6).

## 1. The one list: dependencies.json

A repo lists the GitHub repos it uses directly in `dependencies.json`, at its root. Each entry has three fields:

```json
[
  {"Name": "PathClass",
   "URL": "https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary",
   "Subfolders": ["Functions", "Data"]}
]
```

- **Name:** the library's short name, used in its release folders (`PathClass_2026_12_10`) and in the start-up message.
- **URL:** its GitHub repo. The installer asks GitHub for that repo's newest full release.
- **Subfolders:** the library's folders to put on the MATLAB path.
- **Only direct dependencies:** each library lists its own in its own `dependencies.json`, and the installer installs those too.
- **Never DebugTools:** whenever the list is not empty, the installer installs DebugTools first by itself. (Listed anyway, it is installed once, but the start-up line names it twice: "needs (dependencies.json): DebugTools, DebugTools".)
- **No libraries:** the file holds `[]`, as this template's does.

## 2. What the demo script does at start-up (IVSG BOOTSTRAP v1.7)

The bootstrap block at the end of `script_demo_<Repo>.m`, in `fcn_INTERNAL_setupWorkspace`, in this order:

1. **Checks the repo's folder** before anything is installed:
   - says which folder it runs from, and if MATLAB's current folder was a different one (so a second or older copy run by mistake is noticed);
   - warns if the folder is inside one that OneDrive, Dropbox, Google Drive, iCloud Drive or Box keeps in sync, and says how to fix it: git sees nearly every file as changed there, and pulls fail. It knows the services' folder names, and the OneDrive folders Windows lists in its environment variables. These two only print: they never stop the demo or wait for a key (VDCore W133);
   - warns about a minus sign or a space in the path, then waits for a key.
2. **Reads `dependencies.json`** with MATLAB's own `jsondecode`.
3. **If the list is empty:** says "This <Repo> repo needs no libraries (dependencies.json is empty): nothing to install." and installs nothing. No `Utilities/` folder is made, and nothing from GitHub is asked for.
4. **If the list is not empty:** says "This <Repo> repo needs (dependencies.json): DebugTools, <the names>", then calls the installer (`fcn_INTERNAL_installLibraries`), which:
   - picks the newest installer to hand: `fcn_DebugTools_autoInstallRepos.m` from the newest `Utilities/DebugTools_<date>` release that has it, else the copy in `Installer/`;
   - installs DebugTools, then each listed library (and theirs), each into its own `Utilities/<Name>_<date>` folder, and puts their Subfolders on the path; a release already there is not downloaded again; offline, the newest installed release of each is used;
   - copies itself into `Installer/`, so the repo always has the newest installer (commit that file when it changes).
5. **Puts the repo's own folders on the path** (`repoSettings.ProjectFolders`): with DebugTools' `fcn_DebugTools_addSubdirectoriesToPath` when it is installed, else with MATLAB's own `addpath(genpath(...))`.
6. **Takes off the path** any folders that could hide the repo's functions (`fcn_DebugTools_cleanPath`), when DebugTools is installed; skipped otherwise.
7. **Sets the repo's two flags**, `MATLABFLAG_<REPO>_FLAG_CHECK_INPUTS` = 1 and `..._FLAG_DO_DEBUG` = 0.
8. **Warns if the MATLAB release** is not `repoSettings.ExpectedRelease` (in red with DebugTools' `cprintf` when installed, else in plain text).

## 3. What changes in a repo with libraries

Nothing in the bootstrap block: it is copied verbatim into every repo. Only these:

| Where | In this template (no libraries) | In a repo with libraries |
|---|---|---|
| `dependencies.json` | `[]` | one entry per library it uses directly (section 1) |
| `Installer/fcn_DebugTools_autoInstallRepos.m` | kept, though unused here, so every repo copied from the template has it | needed: the first run downloads DebugTools with it; updated by each install |
| `Utilities/` | never made | made by the first run; one folder per library release; never committed (`.gitignore`) |
| The demo's "Settings for installed libraries (EDIT HERE)" | all lines commented out | a library's settings, uncommented only to override its default |
| The release check (the demo's `if 1==0` block) | installs DebugTools first, only for the check | DebugTools is already installed |
| README "Dependencies" | says none | lists each library and what it is used for |

## 4. A worked example

The hidden test in section 6 makes this repo, in a temporary folder: a copy of Templates with `Installer/` and this `dependencies.json`:

```json
[{"Name": "DebugTools",
  "URL": "https://github.com/ivsg-psu/Errata_Tutorials_DebugTools",
  "Subfolders": ["Functions"]}]
```

(DebugTools stands in for a library here, because it is small and every repo can reach it; in a real repo, list the libraries you use instead.) Running `script_demo_Templates` there printed, on 2026-12-16:

```
This Templates repo needs (dependencies.json): DebugTools, DebugTools
	Adding library: DebugTools_2026_12_14 ...Done.
	Skipping already installed library: DebugTools_2026_12_14
	Copying function fcn_DebugTools_autoInstallRepos.m to Installer folder...Done.
	Adding this project folders to the path:
		Adding subfolder: Functions
		Adding subfolder: Data
		Adding subfolder: DemoScripts
Path clean-up: nothing to take off; 1 outside folder kept.
```

and left `Utilities/DebugTools_2026_12_14/` with DebugTools on the path.

**A full repo with libraries:** Laps (`ivsg-psu/FeatureExtraction_DataClean_BreakDataIntoLaps`) is the template's full worked example; its `dependencies.json` lists the libraries it uses. Before copying from it, check its demo's bootstrap version line: if it is older than v1.7, the layout is the same but the block is older, so copy the block from this template.

## 5. Moving a repo to bootstrap v1.7

Copy the newer block over the old one, from its BEGIN line to its END line, and `Installer/fcn_DebugTools_autoInstallRepos.m` with it (README, "Updating an existing repo"). Also copy one line above the block, in the demo's section "Make sure we are running out of root directory", just before its `cd(filepath);`: `repoSettings.StartFolder = pwd;`. Without it everything works, but the demo cannot say that MATLAB's current folder was a different one. A repo whose `dependencies.json` is `[]` then installs nothing; if its own functions still call DebugTools (`fcn_DebugTools_checkInputsToFunctions`, for example), either move them to native input checks (function template v1.2, as `fcn_Templates_calculatePathLength` shows), or list the library they need.

## 6. How it is checked

Claude's hidden test, `claudeRun_testBootstrapV17` (in `Project_Templates\scratch`, run with `matlab -batch ... -noFigureWindows`):
1. A copy with `[]`, no `Installer/` and no `Utilities/`: starts cleanly, says nothing is installed, makes no `Utilities/`, puts its folders on the path, and its function and a demo run with no DebugTools anywhere.
2. The demo's code: the install is called only when the list is not empty, after the folder check; the release check installs DebugTools on demand.
3. The worked example of section 4 (network): the installer installs DebugTools into `Utilities/` and puts it on the path.
4. The sync-service check on 18 made-up paths (Windows and Mac, and folders with similar names that are not synced) and on the OneDrive environment variables.
5. A copy inside a folder named "OneDrive - Test", started from another folder: the warning comes before the install line, the demo goes on, and both folders are named.

## Tests for the user

(none)

## Open questions

### Question list

(none)

## Change log

- 2026-12-16, Sean Brennan (Q060, Q063 A; drafted unattended by Claude, D030): written with bootstrap v1.6, so the template keeps a clear, tested example of a repo with libraries.
- 2026-12-22, Sean Brennan (D034; W042, from VDCore's request W133; built unattended by Claude): bootstrap v1.7, the check of where the repo is (section 2, step 1).

## Sources

- `script_demo_Templates.m`, IVSG BOOTSTRAP v1.7 block.
- `Installer/fcn_DebugTools_autoInstallRepos.m` (copy from DebugTools_2026_12_14), its header.
