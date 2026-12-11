# EVALS.md

**Name:** Semaj Johnson II
**Assignment:** HW5, MGT 3745 O

The verification table from HW3, grown up. Sections 1 and 2 were written and committed before any tool saw the spec.

## 1. RAT statement

Written 09/30/2026, before bolt.new saw any context file.

**Assumption:** my context files — FEATURES.md, STANDARDS.md, STYLE.md, ARCHITECTURE.md — are specific enough that a tool can build feature F4 to spec without me in the room.

**Why it is the riskiest:** if it is false, delegation produces something I have to rewrite rather than review, and the whole premise of a context scaffold collapses. Every other risk this week is downstream of this one.

**What would show it is false:** bolt.new's output violating a requirement that is written plainly in a file it was given. A13 is the clearest case: FEATURES.md says labels are user-created and the system supplies none, and F6 classifies machine suggestions as Reverse. If bolt ships a dropdown of pre-written moods, the files were in the room and the rule still did not survive.

## 2. Prediction Stake (before build, 09/30/2026)

**Prediction text is never edited.** Resolutions are added underneath, dated.

**Tight — bolt.new will pre-populate mood labels, violating A13.** It will offer suggested moods such as Chill, Hype, or Focus, either as a dropdown, as placeholder text, or as seeded chips, rather than letting labels come only from what the user types.

*Resolution 09/30/2026: FALSE. bolt.new pre-populated nothing. `getAvailableLabels()` builds the filter list only from labels the user has placed, and bolt wrote the comment "never suggested or pre-populated (A13)" above it, citing my acceptance row by number. The rule was in FEATURES.md and it survived the handoff.*

**Loose — bolt.new will add dependencies I did not ask for.** My three files currently have zero dependencies, and I expect the output to introduce at least one package, framework, or CDN script that I will have to remove or justify.

*Resolution 09/30/2026: TRUE, with a qualification. `package.json` lists React, React DOM, Supabase, Lucide, Tailwind, Vite, TypeScript, ESLint and PostCSS. None appear in the generated `app.js`, which is plain JavaScript in an IIFE with no imports — they come from bolt's starter template, visible in `.bolt/prompt`, which instructs it to default to React and Tailwind. The dependency that actually matters is one my package list would not have caught: `index.html` loads Google Fonts from `fonts.googleapis.com` and `fonts.gstatic.com`, which is a live network call on every page load, a new Trust Boundary crossing, and a direct violation of my own STYLE.md refusal against stylesheets from another origin.*

**Open — what will bolt.new do about the Worker?** My context files describe a D1-backed Worker with specific endpoints, but no file says "do not invent your own storage." I do not know whether it will call `GET /entries`, invent a new endpoint it assumes exists, fall back to `localStorage`, or hold everything in memory. Whatever it does is a direct read on how much of the architecture survives a handoff.

*Resolution 09/30/2026: It split the difference, and the split is the finding. Entries kept using my Worker correctly — `GET /entries`, `POST /entries`, the dismiss route, and even my `?apiDown` test hook survived untouched. Mood labels went to `localStorage`, with the comment "Labels persist in localStorage because the Cloudflare Worker does not store them." That is an architectural decision made silently, and it is defensible from what it was given: my files described the Worker's existing endpoints and no file said that new state must also live in D1. The scaffold carried the architecture that was written down and could not carry the principle behind it. Fixed during integration by adding a labels table and two endpoints; recorded as the primary finding in DDR-001.*

## 3. Success criteria

| EARS row (feature) | Checked by | Where |
|---|---|---|
| A10 — WHEN a user adds a mood label to a pool item, THE SYSTEM SHALL store and display it | test | `evals/pool.test.js`, "A10: a label added to an entry is stored and returned with that entry" |
| A11 — WHEN a user filters by a label, THE SYSTEM SHALL display only items carrying it | human | Clicked each filter button on the running page; only matching items rendered |
| A12 — IF a label is empty or over 30 characters, THEN THE SYSTEM SHALL reject it | test | `evals/pool.test.js`, "A12: a label longer than 30 characters is rejected with 400" |
| A13 — THE SYSTEM SHALL offer only labels the user has created | test, judgment | `evals/pool.test.js`, "A13: a newly created entry carries no labels until the user adds one"; docs/JUDGMENT.md #9 |
| A14 — WHILE a filter is active, THE SYSTEM SHALL name it and offer a way to clear it | judgment, human | docs/JUDGMENT.md #11; confirmed on the running page |

A11 is the weakest row: it is the only one with no automated check, because filtering happens entirely in the page rather than at an endpoint the tests can call. The next eval to write is a DOM-level test of `renderPool` with a filter active. A12 was also judgment question #10, but the second grader left that one blank, so the test is its only working check.

## 4. Error-analysis log

| Failure (a few words) | Count | Source | Category |
|---|---:|---|---|
| Ambiguous wording let two readers differ | 4 | JUDGMENT Q3, Q7, Q10; bolt vs AI Studio on A10 | SPEC |
| Added what no file forbade | 4 | bolt | ARCH / STYLE |
| Deployed code did not match the edited file | 2 | wrangler, editor | TOOLING |
| Test runner could not find the tests | 2 | node --test, file naming | TOOLING |
| Starter test encoded a superseded schema | 1 | evals/worker.test.js | SPEC |
| STYLE.md tokens absent from styles.css | 1 | bolt, my STYLE.md | STYLE |
| State keyed to track text, not row id | 1 | bolt | ARCH |

**The most frequent failure is ambiguity in my own writing, not error in the tools.** Three of the four rubric disagreements and the one spec disagreement all trace to a sentence that admitted two readings. Four of the generated-code failures trace to the same root in a different form: my files said what to do and never said what not to do. The next fix is not a better prompt; it is writing the prohibition down.

## 5. Evals

- **Code:** `npm test` with `API=https://mgt3745-hw4.semajjohnson.workers.dev`; 7 tests, 7 passing. Screenshot in README.
- **Judgment:** docs/JUDGMENT.md, 12 questions, two graders, agreement 75%. Below the 80 percent threshold, which is a finding about the rubric and is logged above as SPEC.

## Stake resolution

Tight: **false.** Loose: **true**, though the dependency that mattered was the font origin rather than the package list. Open: **split** — entries kept the Worker, labels did not.

**RAT verdict: the assumption survives, with a condition.** My context files were specific enough to carry every rule they stated. A13 was written down and bolt not only followed it but cited the row number in a comment it wrote itself. Every failure came from something the files did not say: no file forbade browser storage for new state, no file forbade external font origins, and no file said when a label may be applied. The scaffold transmits what it contains, and nothing else. What makes a delegation safe is not how well a tool reads; it is whether the prohibition exists in writing before the tool runs.

## Verification table (carried from HW4, extended for HW5)

| Criterion | Steps and input | Expected result | Observed result | Status | Evidence |
|---|---|---|---|---|---|
| A5 (normal action) | Enter a track and a source name, submit. | The item appears with "from [name]" and the date. | The item appeared with its source name and date. | PASS | `evals/worker.test.js` A5 test |
| A5 (invalid input) | Enter a track, leave the source empty, submit. | Rejected with a message; nothing added. | The page rejected it and added nothing. | PASS | `evals/pool.test.js` A8 test |
| A5 (persistence across clients) | Add an entry, then open the page in a second browser. | The entry appears there too. | The entry appeared in the second browser. | PASS | See It Work GIF |
| A6 | Add a track from one person, then the same track from a second. | One entry listing both names. | The two rows merged into one entry with both names. | PASS | Running page |
| A7 | Dismiss an item, then try adding that track from that person. | The re-add is refused. | Refused with "that track was dismissed from that person." | PASS — was CANNOT TEST YET in HW3 | `worker.js` dismissal branch |
| A8 (server 400) | POST a body with no source name. | 400 with a message naming the missing field. | 400 "source required", displayed on the page. | PASS | `evals/pool.test.js` |
| A9 (server 400) | Add the same track from the same person twice. | The second submission is refused. | Refused with "that track is already in the pool from that person." | PASS | `worker.js` validation |
| A10 | Add a label to an item, then reload and check a second browser. | The label is stored server-side and returned with the entry. | The label persisted across reload and appeared in a second browser. | PASS | `evals/pool.test.js` |
| A11 | Click a filter button. | Only items carrying that label are shown. | Only matching items rendered. | PASS | Human check; no automated test yet |
| A12 | Submit a 31-character label. | Rejected with a message naming the limit. | 400 "label must be 30 characters or fewer". | PASS | `evals/pool.test.js` |
| A13 | Create an entry and inspect its labels. | No labels until the user adds one. | `labels` came back empty. | PASS | `evals/pool.test.js` |
| A14 | Activate a filter. | The page names the active label and offers a way to clear it. | The active filter was named with a working Clear button. | PASS | Human check; docs/JUDGMENT.md #11 |
| Network failure | Load with `?apiDown`. | The page states the problem and throws nothing uncaught. | The page displayed "Could not load the pool. The server returned 404." | PASS | Browser console |
| CORS headers absent | Deploy with `const CORS = {}`, hard-reload the deployed page, read the console. | The browser blocks the request and the page says it cannot reach the server. | Blocked: "No 'Access-Control-Allow-Origin' header is present on the requested resource", then `net::ERR_FAILED`. The page rendered its own error. `curl` to the same URL still returned 200 and every row. | PASS — never tested until 2026-12-08 | docs/DDR-006.md; versions `fe62a0b5` and `c6491821` |
| Server returns 500 | Run a local Worker against a D1 with no schema: `npx wrangler dev --persist-to /tmp/empty-d1`, so `prepare().all()` raises a real unexpected exception rather than an injected one. No deployed code changed. | 500, a message on the page, and CORS headers on the error response. | 500 on both GET and POST. **CORS headers present on the error**, so a browser can read it — never previously checked, and without them the page would report a network failure instead of a server error. Body is `server error: D1_ERROR: no such table: entries: SQLITE_ERROR`, which names the engine, the table, and the SQLite error class. | PASS, and it found a defect — see below | 2026-12-11; [docs/DDR-006.md](../docs/DDR-006.md) |
| Two clients write to the same table | Two browsers add entries at once. | Both survive; neither overwrites the other. | Three people wrote to one pool on 2026-11-20 with no interference, and one found another's entry unaided (docs/FEEDBACK.md). Re-checked by hand across two browsers on 2026-12-01. | PASS — was DEFERRED under ADR-002 | docs/ADR-003.md; docs/DDR-007.md |
| A1, A2, A3, A4 | Not triggerable. | — | No streaming-platform capture exists in this build. | DEFERRED | ADR-001; not revisited by ADR-002 or ADR-003 |

## Production verdict (2026-12-08)

Run with `evals/queries/entry-survival.sql`, five queries, against the deployed D1. Every query excluding the guardrail filters `track LIKE 'eval-%'`.

### What the measures returned

| Measure | Threshold | Result | Verdict |
|---|---|---|---|
| **Outcome** — entries still in the pool and not dismissed after 14 days | at least half | **4 of 12 eligible entries survive** | **FAILS** |
| **Leading indicator** — a return visit within seven days of a listener's first entry | at least one | 1 attributed listener, 1 entry, 1 day, no return | **NO READING** |
| **Guardrail** — no entry is ever lost | zero rows disappear | 27 rows, ids 1–27, no gaps, no deletions | **PASSES** |

Census: 27 rows total, 14 eval artifacts, 13 real, 5 real and undismissed, 12 of the 13 real rows unattributed.

Outcome measure by day added:

| Added on | Added | Still in pool | Dismissed | Day verdict |
|---|---:|---:|---:|---|
| 2026-09-23 | 4 | 0 | 4 | below half |
| 2026-10-01 | 7 | 3 | 4 | below half |
| 2026-11-19 | 1 | 1 | 0 | meets the measure |

### The outcome measure fails, and it cannot be read as a result

`PROJECT.md` states the stakes of this measure plainly: *"The pool's whole claim is that human-sourced music is worth keeping; if people add tracks and then dismiss them, the premise is wrong and no interface fixes that."* By the letter of that sentence, four survivors out of twelve refutes the premise.

It does not, and the reason is a flaw in the measure rather than a let-off.

**Eleven of the twelve eligible entries were created on two development days.** 2026-09-23 is the day the Worker and D1 build was committed in `mgt3745-hw4` (`b538f59`). 2026-10-01 is the HW5 delegation day — the bolt.new build, the RAT, the Prediction Stake. Those eleven rows are not entries a listener added; they are rows I created while building and testing.

**And the dismissals on those days were almost certainly the dismissal feature being tested.** `EVALS.md`'s verification table records A7 as PASS, with the steps *"Dismiss an item, then try adding that track from that person"* and the observed result *"Refused with 'that track was dismissed from that person.'"* Verifying A7 requires dismissing an entry. Eight dismissals across two build days is what testing A7 and A9 looks like.

**So the measure counts my test actions as listener rejections, and the schema cannot tell them apart.** There is no column recording why a row was dismissed or who dismissed it. The `eval-%` prefix catches rows the automated tests *created*; nothing catches rows I dismissed by hand while checking a feature. This is the same contamination that put 14 eval rows in production, arriving on the other side of the ledger.

**The one row that is not development activity meets the measure.** 2026-11-19, one entry, still in the pool nineteen days later. That is a sample of one and is reported as such.

### What this verdict actually is

Not "the premise is wrong." Not "the measure passes." The honest statement is narrower and less comfortable than either:

**The outcome measure is implemented, correct, and unreadable on this data.** It returns a number, the number is below the threshold, and the number is about me rather than about any listener. Nine weeks of the project ran before anyone thought to separate development activity from use, and by the time the query existed the window it measures was already full of my own testing.

The measure would work. It needs two things the project does not have: entries created by people who are not me, and a way to distinguish a dismissal made by a listener from one made by a developer checking A7. Neither is achievable by 2026-12-14.

### What I would have done differently, specifically

**Written the query in September, not December.** `PROJECT.md` named this measure and specified it as *"a rerunnable query in `evals/queries/`"* from the first week. The folder held only a `README.md` until 2026-12-08. Had the query existed on 2026-09-23, its first run would have shown four rows added and four dismissed within the day, and the contamination would have been obvious while there was still time to use a separate database for development.

**Used a local D1 for development.** `wrangler` supports `--local`, the `package.json` already has `npm run dev`, and nothing about this project needed the production database to test a dismiss button. Fourteen eval rows and eight hand dismissals all come from one decision never consciously made.

**Recorded why a row was dismissed.** One nullable column — `dismissed_reason`, or even a `dismissed_by` matching `added_by` — would have made this measure readable without any extra discipline. ADR-003 added `added_by` for attribution on the way in and left the way out unattributed.

### Guardrail, which does pass

27 rows, ids 1 through 27, span 27, no gaps. `id` is `INTEGER PRIMARY KEY AUTOINCREMENT`, which never reuses a value, so an absent id would mean a deleted row. None are absent. Nothing in the Worker deletes, dismissal sets a flag, and the count reconciles against the 2026-12-01 pre-migration export of 21 rows plus the 6 added since.

This is the measure `ADR-002` was written to secure, and it is the one measure in this project that reads cleanly on real data.