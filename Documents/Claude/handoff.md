# Handoff — 2026-12-28 08:36 ET
Was doing: W065 (demo player), W063 (deprecated code) and W064 (solid lines, units): built, tested hidden, committed. Not released.
Files touched (uncommitted): none after this commit. Branch `claude/2026-12-24-records-b` holds code that `main` lacks; no merge request yet: it goes in with the release.
Running now: nothing.
Next step: T008 (Sean's look at demos 1, 5, 7), then prepare the release. Meanwhile W062, the class form: read `Functions/GPS.m` and its test script in the public GPSClass repo (release GPSClass_v2026_12_27) and draft an example class (D042).
Open questions: none.
Waiting on the user: T008.
Waiting on other repos: nothing.
Before the release: README "Release notes" and "Updating an existing repo" for the new version (the wrapper line there is already written); the demo's release line and history; a new version for the "demo script" kind (rules 13 and 14 changed it) in the seven demos and the README table; `Done:` on the receipts (VertexSkeleton W069; Kit W124, W130); skill `merge-and-release`.
Gotchas found this session: pictures caught what the tests did not (labels made longer by a unit covered each other): look at both the picture and the demo's own size (`script_demo_Templates_<topic>_panels_final.png` in scratch). Fast mode of the example function saves time only when the two MATLABFLAG variables are set, as the main demo sets them; the picture script now sets them. `fcn_DebugTools_cleanPath` takes folders outside the repo off the path, a test's own tools folder too.
Not checked: anything on screen (hidden runs only). VertexSkeleton's demos with the fixed player. The cloud-folder warning on a Mac. What slows the processor now and then (W060), and which screen MATLAB saw at 703 x 423 (W059).
Commit message ready: none pending (all committed).
Context not carried over: none.
