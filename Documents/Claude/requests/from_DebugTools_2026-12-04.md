Taken: W001 (2026-12-06 02:16)
Done: bootstrap v1.3 in Templates, commit fcc289f, merged to main 9d2e4dc (PR #5), 2026-12-06 02:45
# Change request from DebugTools, 2026-12-04

**Who asked and when:** Sean Brennan. First asked in the VDCore session, 2026-12-03 23:00 ("seems like we should be 'cleaning' the path at the start of each script_demo_XXXX launch. This is a huge latent bug… so dangerous that we need to wall off the possibility."; VDCore Q119 A, W088). Taken up in DebugTools as W011, 2026-12-03 23:25 (VDCore's request `DebugTools/Documents/Claude/requests/from_VDCore_2026-12-03.md`). Written by Claude in the DebugTools session; writing it here approved by Sean, 2026-12-04 08:58 (DebugTools Q038: A).

## What is wrong or wanted (for IVSG BOOTSTRAP v1.3)
1. **Bug (Mac/Linux): the bootstrap's `fcn_INTERNAL_clearUtilitiesFromPathAndFolders`** (`script_demo_Templates.m`, line 220 on 2026-12-04) splits the path with `regexp(path,'[;]','split')`. On macOS and Linux the path separator is `:`, so the split gives one long string and no Utilities folder is taken off the path. Fix: `regexp(path,pathsep,'split')`. The same fix is made in DebugTools' installer, its test and DebugTools' demo (W011).
2. **Clean the path at every demo start.** Right after the bootstrap puts the repo's own folders on the path (after `fcn_DebugTools_addSubdirectoriesToPath(pwd,this_project_folders)`, line 407), call DebugTools' new path clean-up, which takes off the path, for this MATLAB session only, other repos' library copies, older releases, and any folder holding a function named like one of the repo's. It prints what it removed and never calls `savepath`. Proposed lines:
   ```matlab
   % Take off the path any folders that could hide this repo's functions
   % (other repos' library copies, older releases, same-named functions).
   % This session only: restarting MATLAB gives back the usual path.
   if exist('fcn_DebugTools_cleanPath','file')
       fcn_DebugTools_cleanPath(RepoRoot=pwd);
   end
   ```
   The `exist` guard keeps the bootstrap working for a user whose installed DebugTools predates the function (offline, or near GitHub's rate limit, when the installer uses what is already installed).

## Evidence
- Sean's MATLAB on 2026-12-03 (VDCore chat, 21:55): 27 library folders from 7 other repos were on the path during VDCore's demo, still there after deleting `Utilities` and reinstalling.
- `DebugTools/Functions/fcn_DebugTools_cleanPath.m` and `script_test_fcn_DebugTools_cleanPath.m` (moved from VDCore's `fcn_VDCore_cleanPath`, same logic). Test run hidden 2026-12-04 02:46: ALL TESTS PASSED (made-up paths with other repos' copies, an old release, a personal folder, Mac slashes, a real add-and-remove, fast mode).
- DebugTools' installer test after the `pathsep` fix: PASSED 2026-12-04 (83 s, 0 GitHub API requests).

## The fix tried, and where
- In DebugTools, branch `claude/2026-12-04-DebugTools-W011-cleanPath`; merged and released as DebugTools_2026_12_04b.
- Not tried in Templates: the bootstrap block is changed only in Templates, as a new version.

## Related, coming separately
- DebugTools W009: two more bootstrap v1.2 bugs already fixed in DebugTools' installer (`fcn_INTERNAL_checkForPriorDebugInstall` searches `'DebugTools*.'`, and picks `debugsInstalled(end)`, alphabetical, so an old `DebugTools_v2023_…` can win). A separate request will follow; both could go into v1.3 together. **Followed by** `from_DebugTools_2026-12-05.md` (same folder, 2026-12-05 13:57): these two bugs, plus `dependencies.json` (dependencies of dependencies) and leaving offline to the installer.

## What DebugTools needs back
- Nothing for DebugTools itself, which does not carry the bootstrap (DebugTools D014). The bootstrap's call works only once a DebugTools release that includes `fcn_DebugTools_cleanPath` is out; DebugTools will add its release name here.
- **Released:** `fcn_DebugTools_cleanPath` is in DebugTools_2026_12_04b (2026-12-04 21:29; DebugTools merge 8fb9ebc, PR #10).
- VDCore then drops `fcn_VDCore_cleanPath` when it moves to that release and to bootstrap v1.3.
