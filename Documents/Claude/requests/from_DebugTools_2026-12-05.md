Taken: W002 (2026-12-06 02:16)
Done: bootstrap v1.3 in Templates, commit fcc289f, merged to main 9d2e4dc (PR #5), 2026-12-06 02:45. Open point (item 3, offline first run ends in the installer's error): accepted by Sean, 2026-12-06 03:00 (Templates D006, Q002: A).
# Change request from DebugTools, 2026-12-05

**Who asked and when:** Sean Brennan. Dependencies of dependencies: Sean, 2026-12-04 00:51 (DebugTools D026), design agreed 2026-12-04 (D027, Q035: A; the file D031, Q042: A; the file is the one list D032, Q043: A; offline D030, Q044: A). The two v1.2 bugs: found by Claude in DebugTools on 2026-12-03 while fixing the same code in DebugTools' installer (DebugTools W009). Written by Claude in the DebugTools session; writing it here approved by Sean, 2026-12-05 13:57 (DebugTools Q051: A).

**Goes with:** `from_DebugTools_2026-12-04.md` (same folder): the `pathsep` fix and the `fcn_DebugTools_cleanPath` call. Together, these two files are everything DebugTools asks of bootstrap v1.3. Line numbers below are `script_demo_Templates.m` on 2026-12-05 (bootstrap v1.2, lines 205-462).

## What is wrong or wanted (for IVSG BOOTSTRAP v1.3)

1. **Bug: an old DebugTools can be picked over a new one** (`fcn_INTERNAL_checkForPriorDebugInstall`, lines 251-257).
   1.1 `dir(fullfile(utilitiesFolderSearch,'DebugTools*.'))` relies on Windows matching `'*.'` against names with no dot; on macOS and Linux it likely matches nothing, so the bootstrap reports "Installers are missing" even with DebugTools installed (not tested on a Mac: none here).
   1.2 `debugsInstalled(end)` takes the last name in alphabetical order. An old `DebugTools_v2023_01_18` sorts after `DebugTools_2026_12_05` ('v' comes after '2'), so the old one wins. It can also pick a file, or a look-alike such as `DebugToolsExtra_...`.
   Fix: look for folders named `DebugTools_*` only and pick the newest by the date in the name, as DebugTools' installer has done since 2026-12-03 (`fcn_INTERNAL_findNewestReleaseFolder` in `fcn_DebugTools_autoInstallRepos.m`). Proposed lines in place of 251-257:
   ```matlab
   listing = dir(fullfile(utilitiesFolderSearch,'DebugTools_*'));
   listing = listing([listing.isdir]);
   if ~isempty(listing)
       % Newest by the date in the name, not alphabetical order: an old
       % DebugTools_v2023_01_18 sorts after DebugTools_2026_12_05.
       folderNames = {listing.name};
       sortKeys = cell(size(folderNames));
       for ith_name = 1:length(folderNames)
           dateParts = regexp(folderNames{ith_name}, '(\d{4})[_.](\d{2})[_.](\d{2})([a-z]?)', 'tokens', 'once');
           if isempty(dateParts)
               sortKeys{ith_name} = '';
           else
               sortKeys{ith_name} = cat(2, dateParts{:});
           end
       end
       [~, sortOrder] = sort(sortKeys);
       flag_previousInstallFound = true;
       mostRecentDebugInstall = fullfile(utilitiesFolderSearch, folderNames{sortOrder(end)}, 'Functions');
       % ... the rest as in v1.2 (cd, function handles, cd back)
   ```

2. **The repo's dependency list moves to a file, `dependencies.json`, at the repo root** (D031, D032).
   2.1 Why: today each repo's demo lists its direct dependencies in EDIT HERE (`repoSettings.DependencyURLs`, lines 87-97) and, by hand, the ones below them (`DependencySubdependencyRootNames`), which the bootstrap only prints (lines 303-323); nothing installs them. Since DebugTools_2026_12_05 the installer reads each installed library's own `dependencies.json` and installs what it lists, so a repo needs to name only its direct dependencies, once.
   2.2 The file (DebugTools ships `[]`; a repo with no dependencies besides DebugTools ships `[]`; DebugTools is never listed):
   ```json
   [
     {"Name": "PathClass",
      "URL": "https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary",
      "Subfolders": ["Functions", "Data"]}
   ]
   ```
   2.3 The template repo ships its own `dependencies.json` (`[]`).
   2.4 In the demo's EDIT HERE section, the four `repoSettings.Dependency...` lines and the commented example (lines 87-97) are removed, with one comment line saying the list is in `dependencies.json`.
   2.5 The bootstrap reads the file itself, with MATLAB's built-in `jsondecode` (DebugTools may not be installed yet at that point). Proposed, at the top of `fcn_INTERNAL_setupWorkspace`, in place of lines 298-323:
   ```matlab
   % The repos this repo needs are listed in dependencies.json at its root
   % (each library lists its own, and the installer installs those too).
   dependencyURLs = {};
   dependencySubfolders = {};
   dependencyNames = {};
   listFile = fullfile(pwd,'dependencies.json');
   if exist(listFile,'file')
       dependencyList = jsondecode(fileread(listFile));
       for ith_repo = 1:length(dependencyList)
           dependencyURLs{ith_repo} = dependencyList(ith_repo).URL; %#ok<AGROW>
           dependencySubfolders{ith_repo} = cellstr(dependencyList(ith_repo).Subfolders)'; %#ok<AGROW>
           dependencyNames{ith_repo} = dependencyList(ith_repo).Name; %#ok<AGROW>
       end
   end
   fprintf(1,'This %s repo needs (dependencies.json): %s\n', repoSettings.RepoShortName, ...
       strjoin([{'DebugTools'}, dependencyNames], ', '));
   ```
   (`jsondecode` gives a struct array when every entry has the same fields, as here; a check that also takes a cell array would make it sturdier. DebugTools' `fcn_DebugTools_readDependencyList` handles both and can be the model.)

3. **Offline: let the installer do it.** The v1.2 offline branch (lines 348-379) adds installed folders itself: it matches names with `contains` ('Path' also matches 'PathClass') and takes the first match in alphabetical order, not the newest; it knows nothing of the libraries' own lists. Since DebugTools_2026_12_04 the installer handles offline itself (and when near GitHub's hourly limit): it uses the newest installed release of each library, found by the `installedFrom.txt` marker it writes, walks the libraries' `dependencies.json` files, and if anything is missing it adds nothing to the path and stops with one error listing every missing library and who needs it (D030). Proposed: remove lines 341-379 (the online check and the offline branch) and always call
   ```matlab
   func_handle_autoInstallRepos(dependencyURLs, dependencySubfolders, (0), (-1));
   ```
   One open point for Templates' owner: with no DebugTools installed and only the `Installer/` copy, an offline first run now ends in the installer's error ("connect and run again, or copy a whole Utilities folder from a computer that has run the demo") rather than the bootstrap's own; same outcome, a clearer message.

## Evidence
- DebugTools_2026_12_05 (released 2026-12-05, merge 9a64c3f, PR #11): `fcn_DebugTools_readDependencyList` and its test; the installer's walk with TESTs 20013-20018 of `script_test_fcn_DebugTools_autoInstallRepos` (chain, diamond, cycle, missing libraries listed in one error, depth limit, old and new releases mixed), all PASSED hidden with no GitHub request spent.
- The newest-folder choice (item 1): TEST 20005 of the same test script (newest by date; `DebugTools_v2023_...` loses), in DebugTools since 2026-12-03.
- Installed-only and offline (item 3): TESTs 20010-20012 (W010, B003).

## The fix tried, and where
- In DebugTools only (the installer and its test). Not tried in Templates: the bootstrap block is changed only in Templates, as a new version. The lines above are proposals, not run inside a bootstrap.

## What DebugTools needs back
- Bootstrap v1.3 released, with this file's three items and the 2026-12-04 file's two. Then every repo migrating to v1.3 gets its `dependencies.json` (DebugTools plan W012 4.3: leaves first, each repo by its own change request).
- Nothing changes in DebugTools itself, which does not carry the bootstrap (DebugTools D014). DebugTools' own demo already cleans the path (DebugTools W016, D036).
