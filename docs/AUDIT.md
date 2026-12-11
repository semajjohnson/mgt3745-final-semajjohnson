# Context Scaffold Audits

## Audit 1: 2026-11-03 (before the November 12 check-in)

Run on the scaffold as carried forward from `mgt3745-hw5`, before any file was changed, as the project brief's setup step requires. Facts gathered by running `.github/prompts/audit.prompt.md`; the verdicts are mine.

**What was carried forward.** Ten HW5 files replaced their template stubs unchanged: PROJECT, USERS, FEATURES, ARCHITECTURE, STANDARDS, STYLE, TOOLS, SKILLS, EVALS, CLAUDE. Two HW5 files were carried that the template does not include: `context/README.md` and `context/curiosity/`. Two template files were deliberately **not** overwritten: `AGENTS.md`, because the HW5 version is a placeholder reading "arrives in Module 6" and Module 6 has passed, and `DESIGN.md`, because HW5 has no source for it.

**Last changed** is the date of the last commit touching that file in the HW5 repository, since this repository's history begins with the carry-forward commit.

| File | Reader | Last changed | Finding | Verdict | PR |
|---|---|---|---|---|---|
| PROJECT.md | Me; the grader; any assistant reading `context/` | 2026-10-01 | Has the deliberate reframe and the scope, but **no success measures**. The brief requires three: one outcome, one leading indicator, one guardrail. Also states the build depends on no streaming platform, which FEATURES.md contradicts. | Rewrite | |
| USERS.md | Me; the grader | 2026-10-01 | Two job statements in the required format, two profiles, each claim marked known or assumed. Current and complete against the brief. | Keep | |
| FEATURES.md | Me; the grader; any builder I delegate to | 2026-10-01 | EARS rows, Kano categories, and exclusions all present. Two defects: it still reads "Spotify is the assumed platform," which contradicts PROJECT.md's constraint that the build depends on no streaming platform; and the acceptance rows name `worker.js`, which is `worker/src/index.js` in this template. | Rewrite | |
| ARCHITECTURE.md | Me; the grader | 2026-10-01 | Carries the Gate and both ADR-001 and ADR-002 inline. The brief puts ADRs in `docs/ADR-001.md` and asks ARCHITECTURE.md for a current diagram and the Trust Boundary; it has **neither**. | Merge | |
| STANDARDS.md | Copilot via `.github/copilot-instructions.md`; Claude via CLAUDE.md | 2026-10-01 | Rules are current and the build obeys them: Rule 2 forbids libraries, CDN scripts, and outside API calls, and the inventory confirms zero of each. Names `wrangler.toml` at the repository root; it is at `worker/wrangler.toml` here. | Rewrite | |
| STYLE.md | Copilot; Claude; any builder | 2026-10-01 | Current and specific. References `docs/JUDGMENT.md`, which does not exist in this repository. | Rewrite | |
| TOOLS.md | Me; the grader; rewritten by HW7's Sourcing Audit | 2026-10-01 | Seven rows with crossing statements and switching costs, more thorough than the template's columns. **No Claude row**, although CLAUDE.md and FEATURES.md both name Claude. Columns lack Ring, Checked on, and Limit or price, which HW7 requires. | Rewrite | |
| SKILLS.md | Me | 2026-10-01 | Current, short, and accurate. No findings. | Keep | |
| EVALS.md | Me; the grader | 2026-10-01 | Holds the RAT, four Prediction Stakes, and the HW5 error log. Two broken references: `docs/JUDGMENT.md` does not exist here, and **`evals/pool.test.mjs` will not run** — `package.json` globs `evals/**/*.test.js`, so a `.mjs` file is skipped silently rather than failing loudly. | Rewrite | |
| CLAUDE.md | Claude | 2026-10-01 | Current and specific to this project. Overlaps `context/AGENTS.md`: both state who may change what and how work is reviewed. Not contradictory, but two files now answer one question. | Merge | |
| AGENTS.md | Agents reading `AGENTS.md`; the root pointer file sends them here | Template, unchanged | Kept from the template rather than overwritten with the HW5 version, which is a placeholder. Real content, correct for this repository. | Keep | |
| DESIGN.md | Nobody yet | Template, unchanged | Empty stub. The brief requires it for a project with a visual interface, and The Pool has one. Nothing in HW5 to carry. | Rewrite | |
| context/README.md | Nobody | 2026-09-30 | An index of the scaffold, stale on arrival: claims ten of eleven files are real, calls AGENTS.md a preview "until Module 6" which has passed, and lists `PROBLEM.md`, which no longer exists. The template does not ask for this file, and the directory listing already tells a reader what is in it. | Remove | |
| context/curiosity/ | Nobody | 2026-10-01 | Five optional, ungraded files. `FAILURES.md` holds 2.4 KB of real recorded failures worth keeping. The other four total under 700 bytes and are little more than headings. The brief names eleven context files and these are not among them. | Merge | |

### What the audit found that I did not expect

**A test that cannot fail.** `evals/pool.test.mjs` is named in EVALS.md as the evidence for three acceptance rows, and under this template's test glob it never runs. A skipped test reports nothing, so the scaffold would have gone on citing passing evidence that was never executed. This is the only finding here that was invisible from reading the files alone; it took comparing EVALS.md against `package.json`.

**Four files with no reader.** `context/README.md` and four of the five `curiosity/` files are read by nobody and referenced by nothing. By the brief's own standard, a file nobody reads is a file that will drift, and these had already drifted: the index describes a scaffold that no longer exists.

**The scaffold is more current than the architecture.** Every rules file — STANDARDS, STYLE, CLAUDE, SKILLS — survives this audit with at most a path correction. The two files that need real work, PROJECT and ARCHITECTURE, are the ones carrying requirements the final brief added after HW5 was written. The drift is against the new brief, not against the build.

### Changes made

- Carry-forward of the HW5 scaffold onto the template stubs, unchanged, as the audit baseline: `c37886d`
- 

## Audit 2: 2026-12-08 (final-iteration window, December 9 to 14)
 
Run one day before the window opens, because the work was in hand. Facts gathered by reading every file in `context/` and checking each Audit 1 finding against the current file rather than against memory; the verdicts are mine.
 
**The headline is not about any single file.** Audit 1 issued fourteen verdicts on 2026-11-03. Of the ten that required action, **six were acted on and four were not**, and every one of the six was done in the last eight days rather than in the five weeks available. This is the second time this project has recorded that pattern: [DDR-004](DDR-004.md) notes Audit 1's verdicts sitting unacted for two weeks, and the fix then was the same as the fix now, which is a deadline.
 
| File | Audit 1 verdict | Acted on? | Finding now | Verdict |
|---|---|---|---|---|
| PROJECT.md | Rewrite | **Yes**, 2026-12-08 | Three success measures now present with their 2026-12-08 results, and the Spotify contradiction is gone. Scope and Deferred rewritten for the shared pool per ADR-003. | Keep |
| USERS.md | Keep | n/a | Job 3 added from the 2026-11-20 sessions, marked as later than the September interviews. Four spelling errors in the interview prose fixed. | Keep |
| FEATURES.md | Rewrite | **Partly** | "Spotify is the assumed platform" is gone and A15/A16 were added for `added_by`. But the acceptance table **still names `worker.js` four times** (rows A7, A8, A9 and the 500 row) when the file is `worker/src/index.js` — the exact defect Audit 1 raised, unfixed after five weeks. It also carries a second verification table that duplicates the one in EVALS.md; two tables now answer the same question and can drift apart. | Rewrite |
| ARCHITECTURE.md | Merge | **Yes** | The diagram and Trust Boundary that Audit 1 found missing are both present. But neither mentions `added_by` or ADR-003, so the diagram describes the build as it was on 2026-11-30. | Rewrite |
| STANDARDS.md | Rewrite | **Partly** | The `wrangler.toml` path claim is fixed. Three defects remain and one of them is the most important finding in this audit — see below. Header still reads "Status: ACTIVE in Module 3". | Rewrite |
| STYLE.md | Rewrite | **Yes** | Its reference to `docs/JUDGMENT.md` now resolves, because the file was renamed from `JUDGMENT (1).md` on 2026-12-08. | Keep |
| TOOLS.md | Rewrite | **Yes** | Ring, Checked on, Limit and Exit columns all present; the missing Claude row exists. But every "Checked on" date reads 2026-11-12, and the file says so itself: *"Audit 2 is due in the final-iteration window... Every 'Checked on' date above is from November and will be stale by then."* It is now stale, and today's CORS finding changes what the boundary section says. | Rewrite |
| SKILLS.md | Keep | n/a | Two stale facts. It says bolt "returned nine unused dependencies"; [DDR-005](DDR-005.md) corrected that to eighteen on 2026-12-01. Header reads "Status: ACTIVE in Module 5". | Rewrite |
| EVALS.md | Rewrite | **Yes** | Both broken references fixed on 2026-12-08: the eight `evals/pool.test.mjs` citations now name `pool.test.js`, and `docs/JUDGMENT.md` resolves. Production verdict added; verification table updated with the CORS row. | Keep |
| CLAUDE.md | Merge | **No** | Still overlaps AGENTS.md on who may change what and how work is reviewed. Worse, its closing line instructs any agent to *"Leave STYLE, TOOLS, SKILLS, EVALS and AGENTS as previews."* All five are now real and four are graded. An agent following CLAUDE.md literally would decline to touch them. | Rewrite |
| AGENTS.md | Keep | n/a | Content is correct for the template and **describes a process this project does not follow.** It requires a draft pull request from a branch with a linked DDR for every change, and never writing to `context/` without one. Every commit since 2026-12-01 went directly to `main`. Either the file changes or the practice does. | Rewrite |
| DESIGN.md | Rewrite | **No** | Still the untouched template stub, with `<hex>`, `<px>` and `<family>` placeholders and a rationale section reading `<Why these values, for this user...>`. Outstanding for five weeks. The Pool has a visual interface, so the brief requires it. | Rewrite |
| context/README.md | Remove | **No** | Still present, still stale in exactly the ways Audit 1 described: it calls AGENTS.md "a preview until Module 6", lists PROJECT.md as having graduated from PROBLEM.md, and claims ten of eleven files are real. | Remove |
| context/curiosity/ | Merge | **No** | Still six files. `FAILURES.md` holds 2,428 bytes worth keeping; META, QUESTIONS, README, SOUL and UX total 851 bytes between them and remain headings. | Merge |
 
### What this audit found that I did not expect
 
**The lesson of the entire HW5 error log was never implemented.** `SKILLS.md` closes by saying: *"Before the next delegation, STANDARDS.md gets an explicit prohibition list — no new storage mechanisms, no external origins, no dependencies — because the tool will follow it and will not infer it."* `EVALS.md`'s error analysis reaches the same conclusion twice, and `DDR-005` ends on it. **STANDARDS.md contains no such list.** Its ten rules are instructions about naming, structure, comments, commits, `innerHTML`, labels, source names, `bind()`, credentials and error display. Not one of them forbids a new storage mechanism, an external origin, or a dependency.
 
Two things follow from that, both uncomfortable.
 
First, **Audit 1 described Rule 2 inaccurately.** It recorded Rule 2 as a rule that "forbids libraries, CDN scripts, and outside API calls," and concluded the build obeyed it. Rule 2's actual text is *"Keep structure in index.html, presentation in styles.css, and behavior in app.js. Keep application code inside the IIFE in app.js so nothing becomes an accidental global."* The prohibition appears only in the Split Test paragraph further down, which parenthetically calls it "Rule 2 (separate files, no libraries or API calls)" — describing a rule that does not say that. Audit 1 read the commentary and reported it as the rule. It is the one finding in Audit 1 that was wrong in the direction of reassurance.
 
Second, **`docs/SELF-REVIEW.md` repeats the same error.** Its Craft row, written earlier today, claims STANDARDS.md "states prohibitions rather than only instructions, written *after* the error log established that four generated-code failures came from rules no file forbade." That is false. The correction is listed below and the SELF-REVIEW row is being fixed rather than left standing.
 
So the single most-repeated conclusion in this project — write the prohibition down — was written down as a conclusion four times and implemented zero times, and two audits in a row reported it as done.
 
**A test hook that does not exist.** STANDARDS.md's Rule 6 prompt snippet instructs: *"Test it with `?failSave` in the URL."* `app.js` implements `?apiDown`, not `?failSave`. Any agent handed that snippet would test with a parameter the page ignores and see a normal page, which reads as a pass.
 
**Stale module references across four files.** STANDARDS.md says "ACTIVE in Module 3", SKILLS.md "ACTIVE in Module 5", and STANDARDS.md's Rule 6 commentary says the rule "will change when Module 4 replaces localStorage with a database" — Module 4 happened in September and D1 replaced `localStorage` then. `context/README.md` dates AGENTS.md to a Module 6 that has passed. None of these break anything; together they date the scaffold to mid-semester.
 
**The scaffold has drifted from the build in the opposite direction from Audit 1.** Audit 1 found the rules files current and the architecture files behind. Audit 2 finds the reverse: PROJECT, USERS, EVALS and STYLE are current as of today, while STANDARDS, SKILLS, CLAUDE, AGENTS and ARCHITECTURE describe a project that stopped on 2026-11-30. What moved in the last eight days was ADR-003, `added_by`, the shared pool, and the production verdict — and the rules files were never told.
 
**One unclosed quotation mark.** STANDARDS.md's Rule 7 prompt snippet opens with `"` and never closes it. Cosmetic, and it means the snippet runs to the end of the file if anyone copies it as written.
 
### Changes made
 
- Carry-forward of the HW5 scaffold onto the template stubs, unchanged, as the Audit 1 baseline: `c37886d`
- Audit 1 remediations before the milestone check-in: see [DDR-004](DDR-004.md)
- `docs/JUDGMENT (1).md` renamed to `JUDGMENT.md`; eight `evals/pool.test.mjs` references corrected in EVALS.md: 2026-12-08
- PROJECT.md and USERS.md rewritten for the shared pool; README, FEEDBACK and SELF-REVIEW updated: 2026-12-08
- **Audit 2 remediations, 2026-12-08**, direct commits to `main`:
  - `dc10e22` `docs/JUDGMENT (1).md` renamed; eight `evals/pool.test.mjs` references corrected
  - `3f0d9d1` `evals/queries/entry-survival.sql`, the outcome measure's missing implementation
  - `675e462` production verdict added to EVALS.md
  - `dd492ba` PROJECT.md and USERS.md rewritten for the shared pool
  - `4281fdf` README: eval count, shared pool, known defects
  - `347d258` FEEDBACK.md: disappointment counts, two spellings, a false limitation claim
  - `b3c5314` the CORS experiment owed since September
  - `8135218` STANDARDS.md P1–P9, the prohibition list this audit found was never written
  - `96e0eb9` FAILURES.md moved to `docs/`; `context/curiosity/` and `context/README.md` removed; `worker.js` paths corrected — closing three Audit 1 verdicts
  - `75c8b12` CLAUDE.md and AGENTS.md split, closing Audit 1's Merge verdict
  - `1f8c700` DESIGN.md written and the shared-pool disclosure styled, closing the last Audit 1 verdict
  - `c12f5fb` ARCHITECTURE.md, TOOLS.md and SKILLS.md brought current
  
- **Audit 2 remediations, 2026-12-11**, [pull request #10](https://github.com/semajjohnson/mgt3745-final-semajjohnson/pull/10): the 500-path verification, the last CANNOT TEST YET in `context/EVALS.md`.

**On pull requests.** Audit 1's remediations and most of Audit 2's went to `main` as direct commits, listed above by SHA. Only the final batch went through a pull request. That is a change of practice made on 2026-12-11 and written into `context/AGENTS.md` the same day: routine commits go direct, and the batch an audit verdict produces goes through a branch and a PR so the audit has something to cite. Recording the split rather than implying every remediation was reviewed, because none of the twelve commits above was.