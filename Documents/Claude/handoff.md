# Handoff — 2026-12-06 12:55
Was doing: W012 (demo scripts as exemplars of Sean's demo rules), W013 (third demo, findHalfway) and W014 (demos 4-6: resamplePath, smoothSignal, closestPoint) on branch `claude/2026-12-06-records` (also W009 and this morning's bookkeeping). Done and tested; pushed for Sean's merge. Next with Sean: debugging the demos together and adding style guidance.
Files touched (uncommitted): none after this branch's commit
Running now: nothing
Next step: Sean's T001 (try both demos from the menu); W010 (menu details) after DebugTools answers W011.
Open questions: Q014 (where the DebugTools menu request goes, W011).
Waiting on the user: merge of `claude/2026-12-06-records`; T001; Q014; W006 confirmation once the kit fixes land (requests in `C:\Users\snb10\Desktop\Claude\Project_Templates\requests_out\`, Sean hands them over, D009).
Gotchas found this session: in `CLAUDE.md`, Gotchas section. `input()` cannot run under `matlab -batch`, so the demo builds its menu but skips showing it there; the test runs each entry's text instead. Demo figures wait with `waitforbuttonpress`, but under `-batch` or when hidden they pause 5 s instead (skipped by `pause('off')` in tests).
Commit message ready: `C:\Users\snb10\Desktop\Claude\Project_Templates\commits\Templates\commit_message_Templates_2026_12_06_1255_PASTE_THIS.txt` (used for this branch's commit)
Context not carried over: none
