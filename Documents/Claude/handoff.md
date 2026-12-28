# Handoff — 2026-12-28 09:14 ET
Was doing: release Templates_2026_12_28 (template v1.11): the fast demo player, solid lines and units in demos, `Functions/DEPRECATED`. Merge and release are Sean's (MRG007).
Files touched (uncommitted): none after this commit. Branch `claude/2026-12-24-records-b`.
Running now: nothing.
Next step: check once that the release Templates_2026_12_28 exists and is Latest (`gh release list --limit 3`); if not, the merge or release did not happen. Then W062, the class form, on a new `claude/` branch: read `Functions/GPS.m` and its test script in the public GPSClass repo (release GPSClass_v2026_12_27) and draft an example class (D042).
Open questions: none.
Waiting on the user: nothing after the release.
Waiting on other repos: nothing.
Gotchas found this session: pictures caught what the tests did not (labels made longer by a unit covered each other): look at both the picture and the demo's own size (`script_demo_Templates_<topic>_panels_final.png` in scratch). Fast mode of the example function saves time only when the two MATLABFLAG variables are set, as the main demo sets them. `fcn_DebugTools_cleanPath` takes folders outside the repo off the path, a test's own tools folder too.
Not checked: the new axis labels on screen (T008 was before them; seen in pictures). VertexSkeleton's demos with the fixed player. The cloud-folder warning on a Mac. What slows the processor now and then (W060), and which screen MATLAB saw at 703 x 423 (W059).
Commit message ready: none pending (all committed).
Context not carried over: none.
