# CLAUDE.md

Always-on instructions for any agent working in this repository. Read
[STANDARDS.md](STANDARDS.md) for the human version; this file restates the
always-on parts as rules an agent follows without being asked.

Last reviewed 2026-12-08 (Audit 2). If this file and STANDARDS.md disagree,
STANDARDS.md is the source of truth and this file is repaired to match.

## Read first

[PROJECT.md](PROJECT.md), [FEATURES.md](FEATURES.md), [ARCHITECTURE.md](ARCHITECTURE.md),
[STANDARDS.md](STANDARDS.md), [TOOLS.md](TOOLS.md), [STYLE.md](STYLE.md).

Then the three architecture decisions, because they constrain what you may
build: [ADR-001](../docs/ADR-001.md) chose a hand-built page with no platform
dependency, [ADR-002](../docs/ADR-002.md) moved storage to a Cloudflare Worker
and D1, and [ADR-003](../docs/ADR-003.md) made the pool one shared pool and
added the `added_by` column.

## What you may not do

These come from STANDARDS.md's Prohibitions and from real failures, not from
taste. Each is something a tool has already done in this project because no
file forbade it. Breaking one of these is a defect even if the feature works.

1. **No new storage mechanism.** Every piece of state a user expects to
   survive a reload goes to D1 through the Worker. No `localStorage`,
   `sessionStorage`, IndexedDB, or cookies.
2. **No stylesheet, font, script, or image from another origin.** Everything
   the page loads is served from this repository.
3. **No dependencies.** `package.json` has no runtime dependencies by design.
   Adding one requires a row in TOOLS.md and a DDR written before the install.
4. **No framework and no build step.** No React, no Tailwind, no Vite, no
   bundler, no TypeScript, no `src/` layout for the front end.
5. **No calls to a streaming platform or any third-party API.**
6. **No state keyed to text a user typed.** Keys are row ids.
7. **No test or development run writes to the production database.** Use
   `npm run dev` and `wrangler --local`.
8. **Never write a credential, token, or key into any file in this repository.**

## Canonical agent instructions

1. Name things after the pool's domain: `poolItems` for the stored list,
   `savePool`, `loadPool` and `renderPool` for the three core functions,
   `trackInput`, `sourceInput` and `addedByInput` for the fields. Add new
   names in the same camelCase pattern.
2. Keep all behavior in `app.js` inside its IIFE, all styling in
   `styles.css`, and only markup in `index.html`.
3. When a comment is needed, write why the pool behaves that way, such as why
   rows predating ADR-003 keep a NULL `added_by` rather than being backfilled.
   Do not narrate the line. Delete every `console.log` before saying you are done.
4. Write commit messages about pool behavior, such as "Reject pool items with
   an empty source name." Never write "update files" or "fix bug."
5. Render every track, source, and adder name with `textContent`. Do not use
   `innerHTML` anywhere in `app.js`; nothing in this project needs it.
6. Never build SQL by concatenating strings. Use `prepare(...).bind(...)`.
7. Every entry carries the name of the person a track came from and, since
   ADR-003, the name of the person who added it. The Worker rejects a new
   entry missing either with a 400.
8. Handle failed responses on the page. Never throw to the console. The
   failure path is testable with `?apiDown`, which points the page at an
   endpoint the Worker does not answer.

## Before you say a change is finished

Run it in Live Server or against the deployed page and report what you
actually saw. **Do not invent test results or interview evidence**, and do not
report an acceptance row as satisfied on your own assessment — a tool's claim
that acceptance rows pass is not evidence in this project, because one has
asserted five passes while describing the failure in the same paragraph
([DDR-005](../docs/DDR-005.md), finding 6).

Two checks that have each caught a false pass here: confirm the Worker version
you are testing is the one you deployed, and confirm the test file you changed
is the one the runner matches.

If you were delegated this work, the DDR is written before the work and its
Outcome after, including what broke and what you could not verify.

## Where this file is read from

Root `CLAUDE.md` imports this file for Claude Code. VS Code Copilot uses the
separate `.github/copilot-instructions.md` adapter. A location under
`/context` alone is not a guarantee of automatic discovery.

Setup, test commands, and how work is reviewed are in
[AGENTS.md](AGENTS.md) and are not repeated here. Audit 1 found this file and
AGENTS.md both answering those questions; this is the split.