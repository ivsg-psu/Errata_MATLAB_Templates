# Templates   (project code TMPLT)
<!-- Kit v0.9 (DRAFT), roles per KIT-D029. Made from Claude_BrennanStarterKit profiles: core, matlab on 2026-12-06. Fill in every <...>; delete sections that don't apply. Keep under ~100 lines: this file loads in every session in this repo. -->

**Owner: Sean Brennan (sbrennan@psu.edu)**   <!-- The repo owner (KIT-D029): merges into main, approves exceptions, deletions and copies between repos. In this repo Claude creates its own claude/ branches (D004). Skills say "the repo owner" and mean this person. -->

**Session marker: 📋 Templates**   <!-- One icon per project, from the list in the kit README; no two projects share one (KIT-D022). Every message starts with it, then the time. A second session on this project at the same time adds its role: 📋 Templates·UI. -->

**This file and `Documents/Claude/` are this project's rules and record.** Nothing else holds project rules (no copies in a Claude app project, no stray how-we-work files). If another document disagrees with this one, say so to the user.

## Never open   <!-- KIT-D042. Files and folders Claude must never read, search, copy or check, even when asked indirectly. Each line here ALSO gets deny rules in .claude/settings.json, so Claude Code enforces it: "Read(/<path>)" and "Edit(/<path>)" (a single leading / means "from the repo root"; use /<folder>/** for a whole folder). The deny rules stop Claude's file tools and common shell reads (cat, type); the rule in the global CLAUDE.md covers everything else (scripts, MATLAB). Delete this section only if the repo has no such files. -->
- (none: a public template repo; D005)

## Git
- **Git mode: branch mode**   <!-- "branch mode" (default: Claude commits and pushes only claude/… branches; the repo owner merges into main) or "owner commits" (opt-out: Claude never commits). The two modes differ in .claude/settings.json; .claude/settings.owner-commits.json is the kit's copy of the "owner commits" version. add_kit_to_repo.ps1 -GitMode owner already used it; to switch to owner commits later, the repo owner copies it over settings.json. Details: skill git-workflow. -->
- File sizes: under 20 MB may be committed; over 20 MB goes to `LargeData/` (never committed) unless the repo owner approves an exception, recorded in `Documents/Claude/style_exceptions.md` (KIT-D030). (GitHub warns at 50 MB and refuses 100 MB.) This repo has no `LargeData/` (the template only shows the folder in `.gitignore`), so there is nothing to back up.
- Claude creates its own `claude/<date>-<topic>` branches from `origin/main`, with `--no-track` (D004, L004), commits and pushes them; Sean merges (D003).
- Bookkeeping only (records in `Documents/Claude/`, no significant code): commit on the current `claude/` branch and do not ask Sean to merge; it goes in with the next code work (L002).

## Purpose
The IVSG template for MATLAB code repos, used by hundreds of other repos. It sets how every repo's functions, test scripts, demo, data and install look, and its style. It is itself a small working repo: its demo runs, installs DebugTools, and its one example function passes its tests. New repos are copied from it; existing repos move to its newer versions (skill `repo-migration`). The kit's skill `matlab-ivsg-style` names this repo as the source of truth.

## Start here
- State: `Documents/Claude/handoff.md`, `work_queue.md`, `decisions.md` (handoff and queue are printed at session start by the hook in `.claude/settings.json`).
- Paths on this computer (where this repo is, Claude's work folder `Project_Templates`, GitHub Desktop's git, MATLAB version): `CLAUDE.local.md`, one per computer, not committed. If it is missing, ask the user and create it from the kit's template.
- Design and reference docs: `Documents/Documentation_Templates_<topic>.md`.
- Using the Claude app instead of Claude Code: paste `Documents/Claude/claude_app_project_instructions.md` into the app project's instructions.

## Commands
- Demo: `script_demo_Templates` from the repo root (since bootstrap v1.6 it installs nothing: `dependencies.json` is `[]`; it opens the figure menu). Claude runs it hidden: `matlab -batch "claudeRun_demoTemplates" -sd "<Project_Templates>\scratch"`; a first run from an empty `Utilities`: `claudeRun_testBootstrapV18network` (same folder; `claudeRun_firstRunTemplates` is from before v1.6 and no longer applies).
- Tests: each function's `script_test_fcn_Templates_<verbNoun>` (calculatePathLength, demoPanels, demoMenu, demoIcon). Hidden, in `<Project_Templates>\scratch`: `claudeRun_testDemoScriptsTemplates` (the main demo, the figure menu driven by `MATLABFLAG_TEMPLATES_DEMO_MENU_RESPONSES`); `claudeRun_testPanelDemosTemplates` (every demo, every step); `claudeRun_testDemoPanelsTemplates`, `claudeRun_testDemoMenuTemplates`, `claudeRun_testDemoIconTemplates` (the three demo helpers, Functions only on the path); `claudeRun_testBootstrapV18` (bootstrap v1.8: a copy with `[]` and no Installer installs nothing; the start-up line for six lists; the cloud-folder check and the running folder) and `claudeRun_testBootstrapV18network` (a copy listing DebugTools installs it); `claudeRun_testFunctionTemplateV11` (the example function and its test); `claudeRun_demoPicturesTemplates` (redraws the explanation files' pictures in `Images/`). Older bootstrap tests (`...V13` to `...V17`) check strings of their own versions and no longer apply.
- Release check (slow, every test script): `fcn_DebugTools_testRepoForRelease('_Templates_', 999999)` (the `if 1==0` block in the demo).

## Layout (only what differs from the profile's standard)
- `Installer/`: `fcn_DebugTools_autoInstallRepos.m`, a byte-for-byte copy from a DebugTools release (now DebugTools_2026_12_23, copied in by the installer on 2026-12-23). Never edited here; the installer also copies itself in at each install.
- `DemoScripts/`: demo scripts (`script_demo_Templates_<topic>.m`), run by the demo's menu; no test pairs. Purpose and rules: `Documents/Documentation_Templates_DemoScripts.md`.
- `dependencies.json` (root): the repo's direct dependencies; `[]` here, so since bootstrap v1.6 nothing is installed and there is no `Utilities/` (the release check installs DebugTools on demand). A repo with libraries: `Documents/Documentation_Templates_Dependencies.md`.
- `Functions/fcn_Templates_demoPanels.m`, `_demoMenu.m`, `_demoIcon.m`: the demo navigator, menu and icons (template v1.6); copied into other repos renamed `fcn_<Repo>_...`. Rules: `Documents/Documentation_Templates_DemoScripts.md`; one `Documentation_Templates_DemoExplanation_<topic>.md` per demo.
- `Documents/ExampleTemplatePowerpoint.pptx`, `Documents/Documentation_Templates_template.md`: templates for slides and design docs.
- `Images/`: README images (`README_IMAGES.md` only for now).

## Single sources ("one list in one place")
- The IVSG BOOTSTRAP block: `script_demo_Templates.m`, from its BEGIN line to its END line (now v1.8). Every repo copies it verbatim; it is changed only here, as a new version, with the version in its BEGIN/END lines, the demo's history and README "Release notes".
- A repo's own settings: the demo's two "EDIT HERE" sections. Its dependencies: `dependencies.json`.
- Template versions: the `IVSG template: <kind> vX.Y (date)` line in each template file.

## Conventions for this repo
- Units: none fixed (the example function's paths are unitless).
- A change to the template is a change to hundreds of repos: every bootstrap change gets a new version number, a test that needs no network, an end-to-end demo run and a first run from an empty `Utilities` before it is merged.
- Requests between repos (KIT-D052, skill `change-requests`): other repos ask for template changes with `REQ_<Repo>_<W>.md` files in this repo's mailbox, `%USERPROFILE%\Desktop\Claude\Requests\Templates\`, listed by the start-up hook; each becomes a W-item and gets a receipt. Templates' own requests go to the receiver's mailbox there (the kit's: `_Kit`). Never into another repo's folders.

## Related repos
- Change requests to any repo go to the shared folder `%USERPROFILE%\Desktop\Claude\Requests\<that repo>\`, never into that repo (skill `change-requests`, KIT-D052).   <!-- kit line: update_repo_kit.ps1 keeps it current -->
- DebugTools (`ivsg-psu/Errata_Tutorials_DebugTools`): the installer copy in `Installer/` and the `fcn_DebugTools_*` functions the bootstrap calls; it sends bootstrap change requests here. Requests to it go to its mailbox in `%USERPROFILE%\Desktop\Claude\Requests\` (named as its folder on disk; KIT-D052). Its path on this computer is not yet in `CLAUDE.local.md`.
- Every IVSG MATLAB repo: copies the bootstrap block and layout from here; each moves to a new version in its own session.
- Laps (`ivsg-psu/FeatureExtraction_DataClean_BreakDataIntoLaps`): the full worked example of the template.
- The kit (Claude_BrennanStarterKit): skills `matlab-ivsg-style` and `repo-migration` describe this template and must match it (W007).

## Glossary
- Bootstrap: the install block at the end of every repo's demo script (IVSG BOOTSTRAP vX.Y).
- `Utilities/`: where libraries are installed, one folder per release (`DebugTools_2026_12_05`); never committed.
- Release folder date: newest is picked by the date in the name (a letter after it, `2026_12_04b`, is newer), never by alphabetical order.

## Gotchas
- The bootstrap's functions are local functions of the demo script, so a test pulls their code out of the demo; match `^function` at line start, or the `%% function <name>` comment above it is taken instead (2026-12-06, W001 test).
- Keep these headings in the main demo exactly: `%% IVSG BOOTSTRAP ... BEGIN`, `%% IVSG BOOTSTRAP ... END` and `%% Check if repo is ready for release`. DebugTools' release check finds by them the parts it leaves out when it looks for unlisted DebugTools calls (DebugTools_2026_12_23, W047).
- `ExpectedRelease` is 2025b: on another MATLAB release the demo waits on `pause`; hidden runs use `pause('off')` (2026-12-06).
- New `claude/` branches: as in skill `git-workflow` §3 step 1 (`git switch --no-track -c …`, KIT-D053). Found here first: without `--no-track` a Push from GitHub Desktop goes straight to `main` (2026-12-06 14:52, L004).
- GitHub Desktop and Claude share this checkout, so the branch can change while Claude works. Right before every commit, run `git branch --show-current` on its own and commit only if it answers a `claude/` branch (2026-12-23, L012: a records commit landed on local `main`).
- The session's permission mode can move to acceptEdits mid-session, so edits stop asking without notice (D003).
- Times in messages, the git log and commit-file names: read the clock before writing them. Within 5 minutes of the true time is good enough and needs no slip report: the times are for ordering messages against other sessions' work and for pointing back to a message (L003). Off by more: correct it and say so.
