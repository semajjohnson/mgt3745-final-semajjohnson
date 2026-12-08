# AGENTS.md

Setup, tests, and how work is reviewed. The coding rules are in
[CLAUDE.md](CLAUDE.md) and [STANDARDS.md](STANDARDS.md) and are not repeated
here; Audit 1 found this file and CLAUDE.md both answering the same questions,
and this is the split.

Last reviewed 2026-12-08 (Audit 2).

## Setup

```
npm install
```

The front end is static: open `index.html` with Live Server. It calls the
deployed Worker, so no local Worker is needed to use the page.

For the Worker, run from `worker/`, where `wrangler.toml` lives:

```
cd worker && npx wrangler dev      # local Worker on 127.0.0.1:8787
cd worker && npx wrangler deploy   # deploy
```

Running `wrangler deploy` from the repository root opens a new-project wizard
instead, because it finds no config there.

Deploys and D1 commands need a Cloudflare API token with **both** D1 Edit and
Workers Scripts Edit. A D1-only token migrates the database and is refused on
the deploy, which has cost time twice. Load it so it dies with the terminal
and never reaches a file or shell history:

```
read -rsp "token: " CLOUDFLARE_API_TOKEN && export CLOUDFLARE_API_TOKEN
```

## Test

```
API=https://mgt3745-hw4.semajjohnson.workers.dev npm test
```

Nine evals over `evals/`, run with `node:test`. They test a deployed URL, not
a working copy, so **confirm the Worker version under test is the one you just
deployed** — a green suite against stale code has read as a pass here once
already. `API` is required; the suite throws without it.

The runner globs `evals/**/*.test.js`. A `.mjs` file is skipped silently, which
also cost five weeks once.

The evals currently write to the production database and dismiss rather than
delete, which is why 14 of 27 live rows are test artifacts. New test work uses
`--local`; see P7 in STANDARDS.md.

The success measures are separate from the evals and live in
`evals/queries/entry-survival.sql`. Run each query with
`wrangler d1 execute --command`, not `--file`, which needs a broader token.

## Boundaries

- Never write a credential, token, or key into any file in this repository.
- Never commit `backup.sql` or any `wrangler d1 export` output. It is
  gitignored and it contains the names of real people.
- Never read `.dev.vars`.
- Changes to `context/` are decisions, not edits. A change to PROJECT.md,
  FEATURES.md, USERS.md or ARCHITECTURE.md that follows from an architecture
  decision cites the ADR that requires it.
- Anything delegated to a tool gets a DDR in `docs/`, written before the work,
  with the Trust Boundary in both directions and an Outcome filled in after.

## Review

**This is a solo project and commits go directly to `main`.** The template
version of this file required a draft pull request from a branch with a linked
DDR for every change; Audit 2 found that no commit since 2026-12-01 has
followed that, so the file now describes the practice rather than an aspiration.
What is actually required before a commit:

1. `npm test` passes against the deployed Worker.
2. Anything delegated has its DDR committed first.
3. A claim in a document names the file, command, or commit it comes from, and
   a correction is dated beside the claim it replaces rather than overwriting it.

The group project in `mgt3745-team-Alpha-` does use pull requests, CODEOWNERS,
and review by a named role. That process is not this repository's.