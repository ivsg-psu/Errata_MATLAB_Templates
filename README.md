# Errata_MATLAB_Templates

<!--
The following template is based on:
Best-README-Template
Search for this, and you will find!
-->
<!-- PROJECT LOGO -->
<br />
<p align="center">

  <h2 align="center"> Errata_MATLAB_Templates
  </h2>

  <p align="center">
    The IVSG template for MATLAB code repos. This repo is itself a small, working repo: it runs, it installs its dependencies, and its one example function passes its tests. To start a new repo, copy this one and rename it (see <a href="#starting-a-new-repo">Starting a new repo</a>).
    <br />
    <br />
    <a href="https://github.com/ivsg-psu/Errata_MATLAB_Templates/tree/main/Documents">View Documents</a>
    ·
    <a href="https://github.com/ivsg-psu/Errata_MATLAB_Templates/issues">Report Bug</a>
    ·
    <a href="https://github.com/ivsg-psu/Errata_MATLAB_Templates/issues">Request Feature</a>
  </p>
</p>

IVSG template: README v1.1 (2026-12-12)

***

<!-- TABLE OF CONTENTS -->
<details open="open">
  <summary><h2 style="display: inline-block">Table of Contents</h2></summary>
  <ol>
    <li><a href="#about-the-project">About the Project</a></li>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#installation">Installation</a></li>
        <li><a href="#directories">Top-Level Directories</a></li>
        <li><a href="#dependencies">Dependencies</a></li>
      </ul>
    </li>
    <li><a href="#starting-a-new-repo">Starting a new repo</a></li>
    <li>
      <a href="#updating-an-existing-repo">Updating an existing repo</a>
      <ul>
        <li><a href="#deprecated-functions-and-old-names">Deprecated functions and old names</a></li>
      </ul>
    </li>
    <li><a href="#making-a-release">Making a release</a></li>
    <li><a href="#functions">Functions</a></li>
    <li>
      <a href="#usage">Usage</a>
      <ul>
        <li><a href="#general-usage">General Usage</a></li>
        <li><a href="#calling-convention-required-inputs-then-namevalue-options">Calling Convention</a></li>
      </ul>
    </li>
    <li><a href="#license">License</a></li>
    <li><a href="#release-notes">Release notes</a></li>
    <li><a href="#contact">Contact</a></li>
  </ol>
</details>

***

<!-- ABOUT THE PROJECT -->
## About The Project

Every IVSG MATLAB repo has the same layout, so that anyone in the lab can open any repo and know where to start. This repo shows that layout in the smallest working form:

* one demo script in the root folder, script_demo_Templates.m, which is the only file a user runs first;
* function and test-script pairs in the Functions folder, here one example pair;
* the standard installer, which downloads the dependencies into the Utilities folder.

The demo script has two kinds of sections. Sections marked **EDIT HERE** hold everything a repo changes in the script: its short name, its expected MATLAB release and its folders. The repo's dependencies are listed in one file, dependencies.json, at the repo root (see <a href="#dependencies">Dependencies</a>). The **IVSG BOOTSTRAP** block at the end of the script is the same in every repo and is never edited; a newer version is copied over it whole.

For a full worked example of a library built on this template, see the Laps repo: [FeatureExtraction_DataClean_BreakDataIntoLaps](https://github.com/ivsg-psu/FeatureExtraction_DataClean_BreakDataIntoLaps).

<a href="#errata_matlab_templates">Back to top</a>

***

<!-- GETTING STARTED -->
## Getting Started

To get a local copy up and running follow these simple steps.

### Installation

1. Make sure to run MATLAB R2025b or later. The code requires at least R2021a, because the functions use arguments blocks with Name=Value optional inputs (see <a href="#calling-convention-required-inputs-then-namevalue-options">Calling Convention</a>).

2. Clone the repo

   ```sh
   git clone https://github.com/ivsg-psu/Errata_MATLAB_Templates
   ```

3. Run the main script in the root of the folder, script_demo_Templates.m. This repo needs no libraries, so it installs nothing and needs no internet connection. (In a repo made from the template that lists libraries in dependencies.json, the first run downloads the latest release of each from GitHub, unzips each into its own folder under ./Utilities, and adds those folders to the MATLAB path, as below.) Each demo start also takes off the MATLAB path, for that session only, any folders that could hide this repo's functions, such as other repos' copies of a library or older releases. An internet connection is needed for this first run. On later runs, or if the computer is offline, the newest release of each library already in ./Utilities is used; if one is missing, the installer stops and lists every missing library. To force a fresh install, delete the Utilities folder and run script_demo_Templates again.

4. Confirm it works! If the code works, script_demo_Templates starts without errors, then opens a menu of demos in its own window. Click a demo (or type its number) to watch it: it plays as panels, with buttons along the bottom to step back and forward, pause, change speed, and close. Press Enter in the menu to run the next demo not yet shown; close the menu with its cross button or q.

<a href="#errata_matlab_templates">Back to top</a>

***

<!-- STRUCTURE OF THE REPO -->
### Directories

The following are the top level directories within the repository:
<ul>
 <li>/DemoScripts folder: Demo scripts, named script_demo_&lt;Repo&gt;_&lt;topic&gt;, that show the functions at work, each as panels a reader can step through; the demo script's menu runs them. They are not functions and have no test scripts; each has an explanation file, Documents/Documentation_&lt;Repo&gt;_DemoExplanation_&lt;topic&gt;.md. Purpose and rules: Documents/Documentation_Templates_DemoScripts.md.</li>
 <li>/Data folder: Small data files used by the library, with README_DATA.md describing them. Large data does not go here (see /LargeData).</li>
 <li>/Documents folder: Descriptions of the functionality and usage of the functions and scripts in the repository.</li>
 <li>/Functions folder: All functions of the library, each named fcn_&lt;Repo&gt;_&lt;verbNoun&gt; and each with a test script named script_test_fcn_&lt;Repo&gt;_&lt;verbNoun&gt;. A family of three or more related functions may instead start with the words they share, so that they stay together in a folder listing and in tab completion: fcn_&lt;Repo&gt;_&lt;familyStem&gt;&lt;Topic&gt; (for example fcn_Templates_demoPanels, fcn_Templates_demoMenu and fcn_Templates_demoIcon), with the test script named the same way. A function that has been replaced, or a wrapper that keeps an old name working, goes in the subfolder /Functions/DEPRECATED (see <a href="#deprecated-functions-and-old-names">Deprecated functions and old names</a>).</li>
 <li>/Images folder: Long-term home of the images this README and the Markdown documents in /Documents use, each named after its use (for example DemoExplanation_findHalfway_lastPanel.png), never after a work item. Scratch and review pictures do not go here. Rules: Images/README_IMAGES.md.</li>
 <li>/Installer folder: The installer function that the demo script uses to download and install the dependencies, when dependencies.json lists any. It is a verbatim copy of fcn_DebugTools_autoInstallRepos from DebugTools. This repo lists none, but keeps the folder so every repo made from it has the installer (see Documents/Documentation_Templates_Dependencies.md).</li>
 <li>/LargeData folder: Data files too large for GitHub. Not part of the repo (it is in .gitignore); it is backed up internally.</li>
 <li>/Utilities folder: Created by the installer on the first run of the demo script, in a repo whose dependencies.json lists libraries (this one lists none, so it has none unless the release check installs DebugTools). Holds the dependencies, one folder per library, named by library and release date (for example, ./Utilities/DebugTools_2026_11_17). Not part of the repo (it is in .gitignore).</li>
</ul>

<a href="#errata_matlab_templates">Back to top</a>

***

### Dependencies

This repo needs no libraries: its dependencies.json is `[]`, so script_demo_Templates installs nothing and runs on its own folders and MATLAB (since bootstrap v1.6).

A repo made from the template lists the libraries it uses in dependencies.json at its root. List only the repos it uses directly: each library lists its own dependencies in its own dependencies.json, and the installer installs those too. When the list is not empty, the installer first installs [Errata_Tutorials_DebugTools](https://github.com/ivsg-psu/Errata_Tutorials_DebugTools) (used for the folder setup and for the installer itself), then the list, into ./Utilities. If the repo's own code calls DebugTools functions, replace those calls with MATLAB's own functions where practical; if it still needs DebugTools, list it like any other library. How it works step by step, what changes in a repo with libraries, and a tested worked example: Documents/Documentation_Templates_Dependencies.md. An example with one dependency:

```json
[
  {"Name": "PathClass",
   "URL": "https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary",
   "Subfolders": ["Functions", "Data"]}
]
```

Subfolders are the folders of that library to put on the path.

<a href="#errata_matlab_templates">Back to top</a>

***

<!-- STARTING A NEW REPO -->
## Starting a new repo

1. Create the new, empty repo on GitHub, and clone it.
2. Copy every file and folder of this repo into it, except the .git folder.
3. Choose the new repo's short name, for example `Laps`. Replace `Templates` with it everywhere, in file names and in text:
   * script_demo_Templates.m becomes script_demo_Laps.m
   * fcn_Templates_... and script_test_fcn_Templates_... in Functions
   * the two flag names `flag_Templates_Folders_Initialized` in the demo script
   * the environment flags `MATLABFLAG_TEMPLATES_...` (upper case) in the functions and tests
4. In the demo script, edit only the sections marked EDIT HERE: the short name, the expected release, the folders, and any settings for installed libraries. List the repo's dependencies in dependencies.json (see <a href="#dependencies">Dependencies</a>).
5. Replace the example function and its test with the repo's own, keeping their layout.
6. Rewrite this README for the new repo. Keep the section headings.
7. Run the demo script, then the test scripts, before the first commit.

<a href="#errata_matlab_templates">Back to top</a>

***

<!-- UPDATING AN EXISTING REPO -->
## Updating an existing repo

Template versions are kept at two levels:

* **Each template file** carries its own version line, such as `IVSG template: function v1.0 (2026-11-29)`. It changes only when that kind of file changes.
* **Each repo** carries one release line, in its demo script's header: `IVSG template release: v1.3 (2026-12-06)`. It names the set of template rules the whole repo follows. The table under each release in <a href="#release-notes">Release notes</a> lists the file versions of that release.

A file is current when its version matches the one listed for the repo's release; for example, under release v1.3 a function marked `function v1.0` is current. To bring an older repo up to date, compare its version lines with this repo's, then set its release line:

* **IVSG BOOTSTRAP block** of the demo script: copy the newer block over the old one, from its BEGIN line to its END line. Copy Installer/fcn_DebugTools_autoInstallRepos.m with it.
* **From bootstrap v1.2 or older to v1.3:** move the repo's direct dependencies from the demo's `repoSettings.Dependency...` lines into a new dependencies.json at the repo root (`[]` if none; DebugTools only if the repo's own code needs it, see <a href="#dependencies">Dependencies</a>), then delete those lines.
* **The rest of the demo script, the functions and the tests:** move the repo's own settings and code into the newer layout by hand. The revision history in each file says what changed in each template version.
* **The demo script's revision history:** move the entry of every release already made into <a href="#release-notes">Release notes</a>, word for word, and leave one line for each in the demo script. Only changes not yet released stay there in full (see <a href="#making-a-release">Making a release</a>).
* **Images:** keep in Images/ only the images the README and Documents/ use, and rename any named otherwise (after a work item such as W031, or a test's output name) after its use, `<DocTopic>_<what>.png` (see Images/README_IMAGES.md). Rename with `git mv old new`, update every link to it in the same commit, and check that every image link still opens. Move scratch and review pictures out of the repo.
* **From template v1.5 to v1.6 (demos as panels, the figure menu):** copy Functions/fcn_Templates_demoPanels.m, fcn_Templates_demoMenu.m and fcn_Templates_demoIcon.m with their test scripts, renamed fcn_&lt;Repo&gt;_..., replace the demo script's section "The demo menu", rewrite each demo in DemoScripts as panels (see the six examples), and write one Documents/Documentation_&lt;Repo&gt;_DemoExplanation_&lt;topic&gt;.md per demo. Rules: Documents/Documentation_Templates_DemoScripts.md.
* **From template v1.6 to v1.7:** copy the bootstrap block, and the line `repoSettings.StartFolder = pwd;` just before `cd(filepath);` near the top of the demo script; copy the newer fcn_Templates_demoPanels.m and fcn_Templates_demoMenu.m with their test scripts, renamed as before; label each demo's narration by panel number ("Panel 1 (goal):", "Panel 3:"); take out any code that puts the plot's look back at the start of a step, since each step now starts clean.
* **From template v1.7 to v1.8:** copy the bootstrap block, and Installer/fcn_DebugTools_autoInstallRepos.m with it; search the repo's functions, tests and demos for `fcn_DebugTools_` calls, replace them with MATLAB's own functions where practical, and list DebugTools in dependencies.json if any stay; if the repo has a copy of the demoPanels test script that holds case 90004, copy the newer one.
* **From template v1.8 to v1.9:** copy the newer fcn_Templates_demoPanels.m with its test script, renamed as before. The bootstrap block has not changed.
* **From template v1.9 to v1.10:** copy the newer fcn_Templates_demoPanels.m with its test script, renamed as before. The bootstrap block has not changed, and no function needs a new name.
* **From template v1.10 to v1.11:** copy the newer fcn_Templates_demoPanels.m with its test script, renamed as before. In the demos (and their explanation files and pictures), use solid lines only, put a unit on every measured number, and write axis labels as "Time [s]" (rules 13 and 14 of Documents/Documentation_Templates_DemoScripts.md). In the test scripts, the timing plot's label is "Execution time [ms]". Move replaced functions, and wrappers that keep an old name working, into Functions/DEPRECATED. The bootstrap block has not changed.
* **Functions with new names:** when a function gets a new name and other code still calls the old one, put a wrapper with the old name in Functions/DEPRECATED, never beside the new function (see below).

### Deprecated functions and old names

Code that has been replaced goes in the folder `Functions/DEPRECATED` (this spelling, in capitals), so that Functions shows only what is in use:

* **What goes there:** a function that has been replaced, or a wrapper that keeps an old name working after a function was renamed; each with its test script, if it has one. Move files with `git mv`, so their history is kept.
* **What a wrapper does:** it warns, naming the new function, and calls it. Nothing else:

  ```matlab
  function varargout = fcn_Laps_oldName(varargin)
  % fcn_Laps_oldName
  % DEPRECATED: use fcn_Laps_newName.
  warning('Laps:deprecated', 'fcn_Laps_oldName is deprecated: use fcn_Laps_newName.');
  [varargout{1:nargout}] = fcn_Laps_newName(varargin{:});
  end
  ```

* **Names:** files there may keep names that do not follow `fcn_<Repo>_<verbNoun>`. Everywhere else the naming rule holds.
* **Who may call them:** only older code outside the repo. Nothing else in the repo calls a function in this folder.
* **On the path:** yes. The bootstrap adds Functions with its subfolders, so old callers keep working.
* **The release check** (fcn_DebugTools_testRepoForRelease) leaves the folder out: it does not check the files there or run their test scripts.

<a href="#errata_matlab_templates">Back to top</a>

***

<!-- MAKING A RELEASE -->
## Making a release

The rule for the demo script's revision history: **full notes until the release, one line after it.**

1. Run the release check: in the demo script, the section "Check if repo is ready for release". It runs every test script.
2. Choose the release name: the repo's short name and the date, for example `Laps_2026_12_12`.
3. CUT (not copy) the finished notes out of the demo script's REVISION HISTORY, and paste them into <a href="#release-notes">Release notes</a> under a heading with the release name.
4. In their place in the demo script, leave one line: what the release was about, and its name.
5. Commit, and merge into main.
6. On GitHub, choose "Draft a new release", use the release name as the tag and the title, paste in the notes, and publish.

**Where the full notes live:** in the README's Release notes section. If that makes the README too long, a repo may keep them in a file of their own, `Documents/Documentation_<Repo>_ReleaseNotes.md`; the README's Release notes section is then a short link to that file. Use one place or the other, never both.

<a href="#errata_matlab_templates">Back to top</a>

***

<!-- FUNCTION DEFINITIONS -->
## Functions

#### fcn_Templates_calculatePathLength

The template's example function. It returns the total length of a path, and the distance along the path to each of its points. With IsClosed=true, it adds the segment from the last point back to the first.

```matlab
[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength([0 0; 3 4; 3 8; 0 8], FigNum=1);
```

Its test script, script_test_fcn_Templates_calculatePathLength, shows the standard test layout: DEMO cases (figures 1XXXX), TEST cases (2XXXX), FAST mode cases with a speed comparison (8XXXX), BUG cases (9XXXX), and fail conditions that do not run.

#### fcn_Templates_demoPanels

Plays a demo as a list of panels in one figure, with a control strip along the bottom: a status line, a progress bar (a click jumps to a step), step and panel buttons, Play / Pause, speed, and Close. Every demo in DemoScripts uses it. Copy it into another repo renamed fcn_&lt;Repo&gt;_demoPanels.

#### fcn_Templates_demoMenu

The demo menu in its own figure: one row per demo, marks for demos shown, play all, start over, Close, and a status line. script_demo_Templates opens it. Copy it renamed fcn_&lt;Repo&gt;_demoMenu.

#### fcn_Templates_demoIcon

Draws the icons the navigator and the menu show on their buttons, the same on every computer. Copy it renamed fcn_&lt;Repo&gt;_demoIcon.

<a href="#errata_matlab_templates">Back to top</a>

***

## Usage

### General Usage

Each of the functions has an associated test script, using the convention

```matlab
script_test_fcn_fcnname
```

where fcnname is the function name as listed above. Besides the demo and test cases, each test script has a fast-mode section that times each function with input checks on, with input checks turned off by environment variable, and in fast mode (FigNum=-1).

As well, each of the functions includes a well-documented header that explains inputs and outputs. These are supported by MATLAB's help style so that one can type:

```matlab
help fcn_fcnname
```

for any function to view function details.

<a href="#errata_matlab_templates">Back to top</a>

***

### Calling Convention: Required Inputs, Then Name=Value Options

Required inputs are given in order. Optional inputs are given as Name=Value pairs after the required inputs, in any order, similar to Python keyword arguments. Any option that is not given takes its default. This requires MATLAB R2021a or later. For example:

```matlab
totalLength = fcn_Templates_calculatePathLength(pathXY, IsClosed=true, FigNum=1);
```

FigNum is always the last option. Passing FigNum=-1 runs a function in fast mode: input checks, debugging, and plotting are skipped. Input checks can also be turned off for every function by setting two environment variables. Note that script_demo_Templates sets MATLABFLAG_TEMPLATES_FLAG_CHECK_INPUTS to "1" when it starts, so set these after running it:

```matlab
setenv("MATLABFLAG_TEMPLATES_FLAG_CHECK_INPUTS","0");
setenv("MATLABFLAG_TEMPLATES_FLAG_DO_DEBUG","0");
```

Option names are always checked, even in fast mode. Note that MATLAB matches option names case-insensitively and accepts unambiguous partial names, so `IsClose=` and `isclosed=` both work as `IsClosed=`, while a misspelling such as `IsClsoed=` is an error. This matching cannot be turned off, so please write the full, correctly cased option names; this also keeps the code consistent with Python, where keyword names must match exactly.

<a href="#errata_matlab_templates">Back to top</a>

***

## License

Distributed under the MIT License. See `LICENSE` for more information.

<a href="#errata_matlab_templates">Back to top</a>

***

## Release notes

Releases are listed newest first. Each release's full notes are cut from the demo script's revision history at release time.

### Templates_2026_12_28: Template v1.11

Clearer demos, a faster demo player, and a place for deprecated code. From requests by VertexSkeleton and the lab's Claude kit.

* **Fixed: demos that touch the plot's toolbar no longer slow down.** When a demo's own drawing set or read the plot's toolbar (for example to hide it), fcn_Templates_demoPanels left one old, hidden toolbar behind at every step, and each step took longer than the last. The old toolbars are now deleted.
* **Solid lines only in demos.** Dotted and dashed lines are gone from the seven example demos. Lines are told apart by color, width or a marker.
* **A unit on every measured number and every axis.** In the plot, the legend and the narration: "s = 5 m". Axis labels start with a capital letter and give the unit in square brackets: "Time [s]". The unit is the example's own choice; the functions still take any unit.
* **Functions/DEPRECATED.** A function that has been replaced, or a wrapper that keeps an old name working, has its own folder. It is on the path, so old callers keep working, and the release check leaves it out. See <a href="#deprecated-functions-and-old-names">Deprecated functions and old names</a>.
* **Fast mode, stated correctly.** The fastMode demo's explanation said that fast mode was several times faster. Since the example function checks its inputs with MATLAB's own functions (v1.6), it takes about half the time.

**How to update a repo to v1.11:** see <a href="#updating-an-existing-repo">Updating an existing repo</a>, "From template v1.10 to v1.11".

**What may break:** nothing known. No function's inputs or results have changed.

File versions in release v1.11 (only the changes from v1.10; the rest as listed under v1.10 and older):

| File | Version line |
|---|---|
| Demo scripts (DemoScripts/script_demo_&lt;Repo&gt;_&lt;topic&gt;.m) | demo script v2.2 (2026-12-28) |
| Test script (Functions/script_test_fcn_&lt;Repo&gt;_&lt;verbNoun&gt;.m) | test script v1.3 (2026-12-28) |
| fcn_&lt;Repo&gt;_demoPanels.m | function v1.2 (unchanged kind; see its revision history, 2026_12_28) |
| Installer/fcn_DebugTools_autoInstallRepos.m | copy from DebugTools_2026_12_24 (it updates itself) |

### Templates_2026_12_24b: Template v1.10

Fewer false test failures, and room for a plot's own title. A small release for the demo navigator, fcn_Templates_demoPanels, and its test script. From requests by AStar, Greedy, Dijkstra and VDClass.

* **The timing test passes on a slow or busy computer.** Case 20017 failed now and then with nothing wrong, when the computer drew slowly. It now plays the steps again, more slowly, before it reports a failure.
* **The clean-plot test no longer depends on the computer's screen.** Case 20018 could fail when it was run alone, because MATLAB's default figure was short. It now sets its own figure size.
* **A plot's own title has room in short figures.** In a figure less than 720 pixels tall, the title could touch the text above the plot. The plot now ends slightly lower there. In a very short figure (about 420 pixels), four lines of text above the plot can still touch the title. Demos at the usual size look the same.
* **Names for families of functions.** Three or more related functions may start with the words they share, such as fcn_Templates_demoPanels and fcn_Templates_demoMenu, instead of a verb. See <a href="#directories">Directories</a>, /Functions folder.

**How to update a repo to v1.10:** see <a href="#updating-an-existing-repo">Updating an existing repo</a>, "From template v1.9 to v1.10".

**What may break:** nothing known. In a figure less than 720 pixels tall, a demo's plot is slightly shorter than before.

File versions in release v1.10: as listed under v1.9 and older. The bootstrap block and every version line are unchanged; these files changed (see their revision histories, 2026_12_24):

| File | Version line |
|---|---|
| fcn_&lt;Repo&gt;_demoPanels.m | function v1.2 (unchanged kind) |
| script_test_fcn_&lt;Repo&gt;_demoPanels.m | test script v1.2 (unchanged kind) |

### Templates_2026_12_24: Template v1.9

Color bars in demos. A small release with two fixes to the demo navigator, fcn_Templates_demoPanels. From a request by PlotRoad.

* **A color bar no longer shrinks the plot.** When a demo's steps had a color bar, each step made the plot narrower than the last, until almost nothing was left. Now every step starts from the same plot size.
* **Resizing keeps the color bar in view.** After the figure was resized with a color bar shown, the bar's label could be cut off at the figure's edge. Now the step is drawn again, with room for the bar.

**How to update a repo to v1.9:** see <a href="#updating-an-existing-repo">Updating an existing repo</a>, "From template v1.8 to v1.9".

**What may break:** a demo that moves or resizes the plot's own axes in one step, and counts on them staying so in the next, must now do it in every step.

File versions in release v1.9: as listed under v1.8 and older. The bootstrap block and every version line are unchanged; these files changed (for the first two, see their revision histories, 2026_12_24):

| File | Version line |
|---|---|
| fcn_&lt;Repo&gt;_demoPanels.m | function v1.2 (unchanged kind) |
| script_test_fcn_&lt;Repo&gt;_demoPanels.m | test script v1.2 (unchanged kind) |
| Installer/fcn_DebugTools_autoInstallRepos.m | copy from DebugTools_2026_12_23c (it updates itself) |

### Templates_2026_12_23: Template v1.8

One rule for DebugTools: use it when needed, but no more. A small release.

* **When a repo lists DebugTools.** A repo whose own code (functions, tests, demos) calls DebugTools functions first replaces those calls with MATLAB's own functions, where that is practical. A repo with no dependencies works as an uploaded folder, for example for a student who gives it to an AI agent. If it still needs DebugTools, it lists it in dependencies.json like any other library. This replaces "never list DebugTools". Details: `Documents/Documentation_Templates_Dependencies.md`, section 1.
* **Bootstrap v1.8: DebugTools is named once.** When a repo lists DebugTools, the start-up line named it twice ("DebugTools, DebugTools"). What is installed has not changed.
* **A test that could fail by chance.** Case 90004 in the test of fcn_Templates_demoPanels, which checks that an animation does not get slower as it goes on, now counts what each step leaves behind, where it only timed the steps.

**How to update a repo to v1.8:** see <a href="#updating-an-existing-repo">Updating an existing repo</a>, "From template v1.7 to v1.8".

**What may break:** nothing. A repo on bootstrap v1.7 installs the same libraries, so there is no hurry to update.

File versions in release v1.8 (only the changes from v1.7; the rest as listed under v1.7 and older):

| File | Version line |
|---|---|
| Demo script (script_demo_&lt;Repo&gt;.m), with IVSG BOOTSTRAP v1.8 | main demo v1.9 (2026-12-23) |
| script_test_fcn_&lt;Repo&gt;_demoPanels.m | test script v1.2 (unchanged kind; see its revision history) |
| Installer/fcn_DebugTools_autoInstallRepos.m | copy from DebugTools_2026_12_23 |

### Templates_2026_12_22: Template v1.7

A warning for repos kept in cloud-synced folders, a demo menu that can always be stopped, and smoother animations. From requests by VDCore, PlotRoad and VDClass.

* **Bootstrap v1.7: where am I running?** Before anything is installed, the demo prints the folder it runs from, says so if MATLAB's current folder was a different one, and warns when the repo is inside a folder that OneDrive, Dropbox, Google Drive, iCloud Drive or Box keeps in sync (git then sees nearly every file as changed, and pulls fail), with the fix. It only warns: it never stops the demo or waits for a key.
* **The demo menu's Close always works.** While a demo runs, Close (or q, Escape, or the window's own x) ends that demo, stops "play all" and closes the menu. A demo's window opens beside the menu, not over it.
* **Narration by panel number.** Each panel's text starts with its number as the figure counts it ("Panel 1 (goal):", "Panel 3:", "Panel 6 (summary):"), where "Step 1" used to be on panel 3.
* **Smooth animations at every speed.** A panel may have a `FrameFcn`, which moves the picture between one step and the next by the clock. The example is script_demo_Templates_slidingWindow.
* **Zoom controls for animations, off by default.** `AnimationControls = true` shows a small zoom out, the zoom, and zoom in at the plot's top right corner; the zoom is kept from frame to frame. A panel may also have controls of its own (Tag `demoPanels_panelControl`).
* **Maps.** Map axes (geoaxes) are cleared between steps as other tiles are, and a tile tagged `demoPanels_panelTile` is kept through one panel, so an animation makes its map once.
* **Each step starts with a clean plot.** Limits, scales, ticks, labels and colours set by another step are no longer left over, and a step may give the plot its own title. A legend with many entries gets smaller text, so it stays clear of the x label.
* **Fixed: blank windows and buttons.** After a heavy demo, the next demo's window could stay unpainted for about 15 s, and the Play button could turn blank white after a click (seen and fixed in PlotRoad).

**How to update a repo to v1.7:** see <a href="#updating-an-existing-repo">Updating an existing repo</a>, "From template v1.6 to v1.7".

**What may break:** a demo step that relied on limits, labels or colours set by an earlier step must now set them itself. Code that changes the Play button's picture must find the button by its Tag each time: Play and Pause are now two buttons, and `demoPanels_play` names the one shown.

File versions in release v1.7 (only the changes from v1.6; the rest as listed under v1.6 and older):

| File | Version line |
|---|---|
| Demo script (script_demo_&lt;Repo&gt;.m), with IVSG BOOTSTRAP v1.7 | main demo v1.8 (2026-12-22) |
| Demo scripts (DemoScripts/script_demo_&lt;Repo&gt;_&lt;topic&gt;.m) | demo script v2.1 (2026-12-22) |
| fcn_&lt;Repo&gt;_demoPanels.m and fcn_&lt;Repo&gt;_demoMenu.m | function v1.2 (unchanged kind; see each file's revision history) |

### Templates_2026_12_16: Template v1.6

Demos a reader can step through, chosen from a menu window; and a repo with no libraries installs nothing.

* **Demos as panels.** Every demo in DemoScripts plays as a list of panels through the new function fcn_Templates_demoPanels (from VertexSkeleton's navigator), in one window with a control strip along the bottom: a status line; a progress bar (a dot per step, a tick between panels; a click jumps to that step); back one step, Play / Pause and forward one step centered under the plot, with back one panel and forward one panel set apart; a small speed row (0.25x to 4x); Close at the bottom right. The buttons show standard media icons, drawn by fcn_Templates_demoIcon so they look the same on every computer, and hovering over one shows its words; keys do the same (arrows, space, minus and plus, q or Escape). The plot box is centered and never moves between panels; a demo's legend sits under the plot. Set `demoStartPanel` before running a demo to open it at a panel.
* **Continuous animations you can jump into.** A panel may list `Marks`, the frames worth jumping to: they show as blue ticks on the progress bar, and a click near one lands on it. A long animation's bar is one smooth bar, with no dot per step, and drawing time counts toward each frame's time so the animation keeps its pace. The example is script_demo_Templates_slidingWindow: a window slides along a sine wave whose amplitude and frequency change at four marked moments.
* **A menu window.** The demo menu is its own window, made by the new function fcn_Templates_demoMenu in this repo's own code, no longer DebugTools' Command Window menu: one row per demo ("Demo 1: ..."), a green check once shown, play all, start over, Close, and a status line. Enter runs the next demo not yet shown. A speed set in one demo carries to the next demo run from the menu. Tests give it answers in advance with `MATLABFLAG_TEMPLATES_DEMO_MENU_RESPONSES` (it was `MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES`).
* **An explanation file per demo,** `Documents/Documentation_<Repo>_DemoExplanation_<topic>.md`: how to run it, panel by panel what to notice, the idea with its code, a picture, things to try. Seven examples here. Rules for demos, the menu and explanation files: `Documents/Documentation_Templates_DemoScripts.md`.
* **Bootstrap v1.6: no libraries, no install.** When dependencies.json is `[]`, the demo installs nothing (no DebugTools, no Utilities folder, no internet needed) and puts the repo's folders on the path with MATLAB's own addpath. A repo that lists libraries installs DebugTools and them as before. The release check installs DebugTools just before it runs. How it works, what changes in a repo with libraries, and a tested example: `Documents/Documentation_Templates_Dependencies.md`.
* **Function template v1.2: native input checks.** The example function checks its inputs with MATLAB's own functions (`isnumeric`, `size`, ...), each error with its own ID (`Templates:calculatePathLength:badPath`), in place of fcn_DebugTools_checkInputsToFunctions: much faster, and no library needed.
* **Images are named after their use.** Images/ keeps only the images the README and Documents use, each named `<DocTopic>_<what>.png` (for example `DemoExplanation_findHalfway_lastPanel.png`), never after a work item; review pictures stay out (`Images/README_IMAGES.md`, from VDClass).

**How to update a repo to v1.6:** copy the IVSG BOOTSTRAP v1.6 block (and Installer/ with it); copy fcn_Templates_demoPanels, fcn_Templates_demoMenu and fcn_Templates_demoIcon with their test scripts into Functions, renamed fcn_&lt;Repo&gt;_...; replace the demo script's section "The demo menu"; rewrite each demo as panels (see the six examples) and give each an explanation file; rename images after their use. Details: <a href="#updating-an-existing-repo">Updating an existing repo</a>.

**What may break:** a repo with `[]` whose own functions call DebugTools (for example fcn_DebugTools_checkInputsToFunctions) no longer has DebugTools installed by the demo: move those calls to native checks, or list the library. Tests that drove the old menu with `MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES` must use `MATLABFLAG_<REPO>_DEMO_MENU_RESPONSES`.

File versions in release v1.6 (only the changes from v1.5; the rest as listed under v1.5, v1.4 and v1.3):

| File | Version line |
|---|---|
| Demo script (script_demo_&lt;Repo&gt;.m), with IVSG BOOTSTRAP v1.6 | main demo v1.7 (2026-12-16) |
| Demo scripts (DemoScripts/script_demo_&lt;Repo&gt;_&lt;topic&gt;.m) | demo script v2.0 (2026-12-16) |
| Function (fcn_&lt;Repo&gt;_&lt;verbNoun&gt;.m), and the new fcn_&lt;Repo&gt;_demoPanels, _demoMenu, _demoIcon | function v1.2 (2026-12-16) |
| Images/README_IMAGES.md | README_IMAGES v1.2 (2026-12-16) |
| Installer/fcn_DebugTools_autoInstallRepos.m | copy from DebugTools_2026_12_14 (unchanged) |

### Templates_2026_12_14: Template v1.5

Install fixes found when a repo made from the template was cloned onto a new computer.

* Bootstrap v1.5: the repo's folder is checked before the install, so its warning about a minus sign or a space comes first. A plain `git clone` of an `ivsg-psu-...` repo gives a folder with minus signs; installers from DebugTools_2026_12_14 on work there (older ones stopped with "Invalid use of operator."), so copy the newer Installer/ file with the block. Warnings wait for a key only when someone can press one, so `matlab -batch` runs no longer stop on `pause`. A DebugTools folder in Utilities is used only if it holds the installer, so an old `DebugTools_v2023_...` folder no longer stops the demo.
* Functions: the plot keeps its figure and axes handles and gives them to every plotting call (`plot(axesHandle, ...)`, `title(axesHandle, ...)`), so nothing can land in another figure.

File versions in release v1.5 (only the changes from v1.4; the rest as listed under v1.4 and v1.3):

| File | Version line |
|---|---|
| Demo script (script_demo_&lt;Repo&gt;.m), with IVSG BOOTSTRAP v1.5 | main demo v1.6 (2026-12-14) |
| Function (fcn_&lt;Repo&gt;_&lt;verbNoun&gt;.m) | function v1.1 (2026-12-14) |
| Installer/fcn_DebugTools_autoInstallRepos.m | copy from DebugTools_2026_12_14 |

### Templates_2026_12_12: Template v1.4

The first GitHub release of this repo. It holds template v1.4 and everything before it (v1.0 to v1.3, below, were never released on their own).

* New folder DemoScripts, beside Functions, for demo scripts (see <a href="#directories">Directories</a>), with six examples. They are not functions and have no test-script pair. The demo script opens with a menu that runs them, built from one EDIT HERE list. To move a repo to v1.4: add the folder and `'DemoScripts'` to ProjectFolders, move any demo scripts into it, and add `Data/answersSoFar_*.mat` to .gitignore.
* Each demo script shows one figure, titled with its menu option, whose title tells the goal, the setup, each step (at least 2 s each) and a summary; nothing is printed to the Command Window. Rules: `Documents/Documentation_Templates_DemoScripts.md`.
* The demo's RepoShortName comment spells out the two debug flags, `MATLABFLAG_<REPO>_FLAG_CHECK_INPUTS` and `MATLABFLAG_<REPO>_FLAG_DO_DEBUG`, which the release check looks for as text. Before, every repo made from the template failed that check.
* The demo menu needs DebugTools 2026_12_07b or later (installed by the demo): choosing s (start over) no longer asks "Do you really want to submit this?", and tests can drive the menu under `matlab -batch` with scripted answers. Details: `Documents/Documentation_Templates_DemoScripts.md`, section 5.
* At the end of a demo, a key press or click in its figure ends the demo and closes the figure (the last line of the figure's title says so).
* Test scripts: each DEMO case shows the call exactly as a person would type it, with each input explained; lines only the test needs are marked "For automatic testing only"; checks that capture output go in TEST cases. A step that may take more than about 2 seconds first prints what it does and about how long, and a long loop shows its progress, with a waitbar hidden when MATLAB has no desktop (see the speed comparison in the example test script).
* Bootstrap v1.4: when a demo starts, DebugTools says in one line what it took off the MATLAB path (`fcn_DebugTools_cleanPath` with `Report="oneLine"`). From DebugTools_2026_12_12 on, it prints nothing unless asked. With an older DebugTools, the call is made the old way.
* Test scripts: "Make sure plot opened up" now looks in the case's own figure, `assert(~isempty(findobj(figHandle,'Type','axes')))`, in place of `assert(isequal(get(gcf,'Number'),figNum))`. In hidden runs (`matlab -batch`), MATLAB sometimes makes an earlier figure current, so the old check failed at random. To update a test case: keep the handle (`figHandle = figure(figNum); clf(figHandle);`), give it to `sgtitle`, and change the check.
* New README section <a href="#making-a-release">Making a release</a>, and a step in <a href="#updating-an-existing-repo">Updating an existing repo</a> that shortens an older demo's revision history. A repo with a long README may keep its full release notes in `Documents/Documentation_<Repo>_ReleaseNotes.md`.
* The Images folder also holds the figures for the Markdown documents in Documents, linked as `../Images/<name>.png` (see Images/README_IMAGES.md).

File versions in release v1.4 (only the changes from v1.3; the rest as listed under v1.3):

| File | Version line |
|---|---|
| Demo script (script_demo_&lt;Repo&gt;.m), with IVSG BOOTSTRAP v1.4 | main demo v1.5 (2026-12-12) |
| Demo scripts (DemoScripts/script_demo_&lt;Repo&gt;_&lt;topic&gt;.m), new | demo script v1.0 (2026-12-06) |
| README.md | README v1.1 (2026-12-12) |
| Images/README_IMAGES.md | README_IMAGES v1.1 (2026-12-10) |
| Test script (Functions/script_test_fcn_&lt;Repo&gt;_&lt;verbNoun&gt;.m) | test script v1.2 (2026-12-12) |
| Installer/fcn_DebugTools_autoInstallRepos.m | copy from DebugTools_2026_12_12 |

### 2026_12_06: Template v1.3 (published in release Templates_2026_12_12)

* Bootstrap v1.3, from two DebugTools change requests:
  * The repo's dependencies are listed in dependencies.json at the repo root, not in EDIT HERE. Only direct dependencies are listed: the installer reads each library's own dependencies.json and installs those too. The four `repoSettings.Dependency...` settings are gone.
  * Every demo start takes off the path, for that MATLAB session only, folders that could hide the repo's functions (other repos' library copies, older releases), with `fcn_DebugTools_cleanPath`.
  * The newest installed DebugTools is found by the date in its folder name; before, an old `DebugTools_v2023_...` could win over a newer one by alphabetical order, and on Mac/Linux none was found.
  * The path is split with `pathsep`, so clearing Utilities from the path also works on Mac/Linux.
  * Offline use is left to the installer, which uses the newest installed release of each library and lists any missing ones.
  * Installer/fcn_DebugTools_autoInstallRepos.m is the copy from the DebugTools release that reads dependencies.json.
* Versions at two levels: each file's own `IVSG template: <kind>` line, and one `IVSG template release` line per repo, in the demo header (see <a href="#updating-an-existing-repo">Updating an existing repo</a>). The example function now has its version line.

File versions in release v1.3:

| File | Version line |
|---|---|
| Demo script (script_demo_&lt;Repo&gt;.m), with IVSG BOOTSTRAP v1.3 | main demo v1.3 (2026-12-06) |
| Function (fcn_&lt;Repo&gt;_&lt;verbNoun&gt;.m) | function v1.0 (2026-11-29) |
| Test script (script_test_fcn_&lt;Repo&gt;_&lt;verbNoun&gt;.m) | test script v1.0 (2026-11-29) |
| README.md | README v1.0 (2026-11-29) |
| Data/README_DATA.md | README_DATA v1.0 (2026-11-29) |
| Images/README_IMAGES.md | README_IMAGES v1.0 (2026-11-29) |
| Installer/fcn_DebugTools_autoInstallRepos.m | copy from DebugTools_2026_12_05 |

### 2026_11_29: Template v1.0 to v1.2 (published in release Templates_2026_12_12)

* The repo is now a runnable skeleton, named Templates, in place of the Laps example. The Laps functions and images were removed; the Laps repo is the full worked example.
* Demo script: settings each repo changes are gathered in "EDIT HERE" sections; the install code is one verbatim "IVSG BOOTSTRAP" block; the expected MATLAB release is a setting; class-repo folders are switched on by FlagClassRepo; settings for installed libraries are shown commented out.
* One example function and test pair: fcn_Templates_calculatePathLength.
* Each template file carries a version line.
* Bootstrap v1.1 (main demo v1.1): the demo script prints the repo's direct and indirect dependencies before installing, read from DependencySubdependencyRootNames. Taken from the Laps repo, the first repo moved to the template.
* Bootstrap v1.2: in a class repo, Submissions and StudentWork are created before the path is set, and ProjectFolders is the only list of folders put on the path (found in VDClass).

<a href="#errata_matlab_templates">Back to top</a>

***

<!-- CONTACT -->
## Contact

Sean Brennan - [sbrennan@psu.edu](mailto:sbrennan@psu.edu)

Project Link: [https://github.com/ivsg-psu/Errata_MATLAB_Templates](https://github.com/ivsg-psu/Errata_MATLAB_Templates)

<a href="#errata_matlab_templates">Back to top</a>

***
