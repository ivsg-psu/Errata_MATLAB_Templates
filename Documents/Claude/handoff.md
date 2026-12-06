# Handoff — 2026-12-06 14:55
Was doing: template v1.4: DemoScripts folder and menu (W009), demo rules and exemplars (W012), six demos (W013, W014), the debug-flag names in the demo (W015), plus this morning's bookkeeping. Merged by Sean: PR #11, main at cd8f7b7. The first records commit after it (05402bd) reached `main` by Sean's Push at 14:52, because `claude/2026-12-06-after-v14` tracked `origin/main` (L004); that branch is spent. Bookkeeping since then is on local branch `claude/2026-12-06-records-b` (made with `--no-track`; not pushed, L002).
Files touched (uncommitted): none after this branch's commit
Running now: nothing
Next step: W016 when DebugTools' next release is out (rerun the release check; confirm DemoScripts is accepted). W010 (menu details) after DebugTools answers W011. Debugging the demos with Sean (style guidance into section 3 of `Documents/Documentation_Templates_DemoScripts.md`).
Open questions: Q014 (where the DebugTools menu request goes, W011).
Waiting on the user: T001 (demos 1, 2 not yet reported); Q014; W006 confirmation once the kit fixes land (requests in `C:\Users\snb10\Desktop\Claude\Project_Templates\requests_out\`, Sean hands them over, D009).
Gotchas found this session: in `CLAUDE.md`, Gotchas section. `input()` cannot run under `matlab -batch`, so the demo builds its menu but skips showing it there; the test runs each entry's text instead. Demo figures wait with `waitforbuttonpress`, but under `-batch` or when hidden they pause 5 s instead (skipped by `pause('off')` in tests). The release check (DebugTools_2026_12_05) crashes on `dependencies.json` = `[]`; fixed in DebugTools' next release (D012).
Commit message ready: none pending (the last file, `C:\Users\snb10\Desktop\Claude\Project_Templates\commits\Templates\commit_message_Templates_2026_12_06_1441_PASTE_THIS.txt`, was used for d12ec5c on `claude/2026-12-06-records`)
Context not carried over: none
