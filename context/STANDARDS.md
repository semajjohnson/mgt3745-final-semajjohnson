# Standards

Status: ACTIVE. Last reviewed 2026-12-08 (Audit 2).

If this file and `context/CLAUDE.md` disagree, STANDARDS.md is the source of truth, and CLAUDE.md is repaired to match.

## Rules

1. Name JavaScript identifiers in descriptive camelCase that says what they hold or do, such as poolItems, savePool, and renderPool. Short conventional names like event, index, and item are fine when their role is obvious.
2. Keep structure in index.html, presentation in styles.css, and behavior in app.js. Keep application code inside the IIFE in app.js so nothing becomes an accidental global.
3. Comments explain why code exists, not what it does. Remove console.log and other debug output before submitting.
4. Commit messages name the behavior that changed and why, such as "Require a source name before saving a pool item," not "update app.js."
5. Forbidden: inserting user text with innerHTML. Track and source names are always rendered with textContent.
6. Every form control has a label, and success and error messages appear in announced elements. When savePool fails, the user's typed track and source stay in the inputs.
7. Every pool item shows the name of the person it came from, and since ADR-003 also the name of the person who added it. An item without a source name is never saved or displayed.
8. User values reach SQL through `bind()`, never string concatenation.
9. No credential in the repository. Database ids are addresses and may appear in `wrangler.toml`.
10. A failed request is shown to the user on the page and is never thrown in the console.

## Prohibitions

Added 2026-12-08. Every rule above says what to do. **Not one of them said what not to do, and every generated-code failure this project recorded came through that gap.** `EVALS.md`'s error analysis reaches that conclusion twice, `SKILLS.md` closes on it, and `DDR-005` ends on it — and Audit 2 found that the list had still never been written, five weeks after Audit 1 reported Rule 2 as containing it. This is that list.

Each one names the failure that produced it. A tool will follow a numbered prohibition and will not infer an unstated one.

- **P1. No new storage mechanism.** Every piece of state a user expects to survive a reload goes to D1 through the Worker. No `localStorage`, `sessionStorage`, IndexedDB, or cookies. *bolt.new put mood labels in `localStorage` because no file said new state must live in D1 — [DDR-005](../docs/DDR-005.md), finding 1.*
- **P2. No stylesheet, font, script, or image from another origin.** Everything the page loads is served from this repository. *The HW5 delegated build returned `fonts.googleapis.com` and `fonts.gstatic.com` links, a live network call on every page load — [DDR-005](../docs/DDR-005.md), finding 4.*
- **P3. No dependencies.** `package.json` has no runtime dependencies and this is deliberate. Adding one requires a row in [TOOLS.md](TOOLS.md) and a DDR before the install, not after. *bolt returned eighteen packages, none imported by the generated code.*
- **P4. No framework and no build step.** No React, no Tailwind, no Vite, no bundler, no TypeScript, no `src/` layout for the front end. *bolt's starter template is `bolt-vite-react-ts` and it returned a Vite project layout pointing at files that do not exist in this repository — [DDR-005](../docs/DDR-005.md), finding 3.*
- **P5. No calls to a streaming platform or any third-party API.** [ADR-001](../docs/ADR-001.md) chose a build that depends on no platform, and ADR-002 and ADR-003 did not revisit that.
- **P6. No state keyed to text a user typed.** Keys are row ids. *bolt keyed labels to the lowercased track name, so two tracks sharing a title would have collided and a label would have outlived the dismissal of its item — [DDR-005](../docs/DDR-005.md), finding 2.*
- **P7. No test or development run writes to the production database.** Use `npm run dev` and `wrangler --local`. *14 of 27 rows in the live database are eval artifacts, because the evals ran against production and dismiss rather than delete — [DDR-007](../docs/DDR-007.md). This prohibition arrives too late to prevent that and in time to stop it continuing.*
- **P8. A tool's own claim that acceptance rows pass is not evidence.** Every acceptance row is verified by a test, a judgment eval, or a hand check that I ran. *bolt's completion summary asserted all five of A10–A14 satisfied in the same paragraph in which it disclosed storing the data in the browser — [DDR-005](../docs/DDR-005.md), finding 6.*
- **P9. No credential is ever typed into a shared chat, a file, or a shell prompt.** Load it with `read -rsp` into an environment variable that dies with the terminal. *Three credential-handling failures: 2026-11-10, and twice on 2026-12-01 — [DDR-007](../docs/DDR-007.md).*

## Split Test

**Corrected 2026-12-08.** The version of this section written in Module 3 referred to "Rule 2 (separate files, no libraries or API calls)." Rule 2 says nothing about libraries or API calls, and Audit 1 read this parenthetical as the rule's content and reported the prohibition as present. That is why the Prohibitions section above exists. The analysis below is unchanged except for naming the right rules.

**P3, P4 and P5 (no dependencies, no framework, no third-party API).** These apply to every task, since any change could add a script or an API call. They stay the same until ADR-001 is superseded. If they were missing, an agent could pull in the Spotify SDK and that pattern would be copied forward into later tasks, which is poisoning. Verdict: belongs in CLAUDE.md. *They were missing, for the whole of HW5.*

**Rule 2 (separate files, code inside the IIFE).** Applies to every task that touches the front end. Verdict: belongs in CLAUDE.md.

**Rule 6 (labels, messages, and keeping input when savePool fails).** This applies only to tasks that touch the form or saving, not to styling or documentation. It changed once already, when ADR-002 replaced `localStorage` with D1 in Module 4. Keeping it in CLAUDE.md risks confusion, where an agent adds save-error handling to an unrelated task. Verdict: belongs in the prompt for the task that needs it.

Prompt snippet: "This task touches the form or savePool. Keep every field labeled and put messages in `#form-error` and `#save-status`. Reject an empty track, source, or adder name before calling savePool. A failed save means the server write itself failed; when that happens, leave the typed values in their inputs and do not change the list. Test the failure path with `?apiDown` in the URL, which points the page at an endpoint the Worker does not answer."

**Rule 7 (every pool item shows a source name).** This applies only to tasks that save, load, or render pool items. It will change whenever acceptance criterion A5 in FEATURES.md changes, and it did change: ADR-003 added `added_by` and acceptance rows A15 and A16. Keeping a copy in CLAUDE.md risks clash, because the file and FEATURES.md would give two versions of the same requirement. Verdict: belongs in the prompt for the task that needs it.

Prompt snippet: "This task touches pool items. Never save, load, or display an item whose source name is empty. Check it at submit and again in loadPool. Since ADR-003 an item also carries `added_by`, which the Worker requires on new entries and which is NULL on rows predating 2026-12-01."

## Colleague Test

Reader: Prince.

What they understood: the page stores a list of tracks with source names, renders them with textContent, keeps code in app.js inside the IIFE, and uses no external libraries.

What they asked about: what counts as a "failed save." Rule 3's example mentioned it, but the failure rules had moved out of CLAUDE.md in the split test, so nothing said whether it meant empty fields or storage errors.

Revision: I changed rule 3's comment example so it no longer refers to save behavior, and added a definition of a failed save to the rule 6 prompt snippet. Invalid input is rejected before savePool runs; a failed save means the storage write itself failed.

**Note added 2026-12-08.** Prince reported understanding that the page "uses no external libraries" — which was true of the build and was not written in this file. He inferred a prohibition from reading the code rather than from reading the standard, which is exactly what a delegated tool cannot do. That reading should have been the signal that the rule was missing, nine weeks before Audit 2 found it.