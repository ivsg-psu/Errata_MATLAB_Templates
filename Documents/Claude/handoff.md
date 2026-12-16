# Handoff — 2026-12-16 13:14 ET
Was doing: Templates_2026_12_16 (template v1.6) is merged (PR #18, main 0d8dd84) and released by Sean at 13:12 (W040 done; W034-W036, W041 in it). Receipts to VertexSkeleton (W026) and VDClass (W108) have Done and Check lines. Session shut down after this handoff.
Files touched (uncommitted): none after the records commit on `claude/2026-12-16-bootstrap-v17`.
Running now: nothing.
Next step: W042 (VDCore's request W133, its priority 1): on branch `claude/2026-12-16-bootstrap-v17` (made 13:13 from the released main, holds only this records commit), build IVSG BOOTSTRAP v1.7 in `script_demo_Templates.m`: before installing, warn (never stop; VDCore's D220 caution) when the repo folder is inside a cloud-synced folder (folder names of OneDrive, Dropbox, Google Drive, iCloud Drive, Box; the OneDrive environment variables), naming the service and the fix; print the folder the demo runs from, and say so when MATLAB's current folder differs. Design reference: VDCore's `fcn_VDCore_checkRepoLocation` (described in the request; read the request, not VDCore's repo). Needs: a no-network test, an end-to-end demo run, a first run from an empty folder, version lines, README release notes. Then a release; Done receipt to VDCore with a Check line.
Open questions: Q067 (play-all button as text or drawn icon; Claude chose text, D031).
Waiting on the user: Q067.
Waiting on other repos: the kit (W038), DebugTools (W037, W039): no receipts as of 13:13. Taken from others: VDCore W133 (W042; receipt Taken, next release).
Gotchas found this session: L009 mock up layouts before code; L010 a check request names the one command to run; L011 read the clock through MATLAB. A legend rebuilt in every animation frame costs about 60 ms (DemoScripts rule 10). An amplitude step in a sine jumps unless it falls on a zero crossing.
Commit message ready: none pending (all committed).
Context not carried over: none.
