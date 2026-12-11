// worker/test/key.test.js
// The key-leak test. Run with:  npm run test:proxy
//
// The course template shipped a Gemini proxy, and this file tested that the
// proxy's responses never echoed a Google API key. That proxy was deleted in
// the port commit, because FEATURES.md classifies algorithmic suggestion as
// Reverse, so this test skipped on every run and reported `pass 0, fail 0` —
// which in a summary line is indistinguishable from a pass. Found 2026-12-11,
// and it is the sixth instance in this project of a check reporting success
// without running; the others are in docs/FAILURES.md.
//
// Rewritten to test the credential exposure this project actually has. It has
// never held a Google key. It has held Cloudflare API tokens, and mishandled
// them three times (2026-11-10, and twice on 2026-12-01), so those are the
// patterns worth asserting against.
//
// Scope, stated so this file is not mistaken for more than it is: this checks
// what the deployed Worker *returns*. It cannot prove no credential exists in
// the repository — that is STANDARDS.md P9 and the .gitignore entry for
// backup.sql — and it does not cover the 500 branch, which cannot be triggered
// on a deployed Worker. The 500 body was inspected by hand on 2026-12-11
// against a local Worker and contains a D1 error string, not a credential;
// that finding is in context/EVALS.md.

import { test } from "node:test";
import assert from "node:assert/strict";

// Defaults to the deployed Worker so `npm run test:proxy` runs rather than
// skips. Override with API= to point it at a local one.
const API = process.env.API || "https://mgt3745-hw4.semajjohnson.workers.dev";

const SECRET_PATTERNS = [
  [/AIza[0-9A-Za-z_\-]{20,}/, "a Google API key"],
  [/cfat_[0-9A-Za-z_\-]{30,}/, "a Cloudflare API token"],
  [/v1\.0-[0-9a-f]{32,}/, "a Cloudflare global API key"],
  [/[Bb]earer\s+[0-9A-Za-z._\-]{20,}/, "a bearer token"],
  [/[\"']?(api[_-]?key|secret|password|token)[\"']?\s*[:=]\s*[\"'][^\"']{12,}[\"']/i,
    "a named credential field"],
];

function assertNoSecret(text, where) {
  for (const [pattern, name] of SECRET_PATTERNS) {
    assert.doesNotMatch(text, pattern, `${where} looks like it contains ${name}`);
  }
}

test("no route returns anything that looks like a credential", async () => {
  const routes = [["GET", "/"], ["GET", "/entries"], ["GET", "/not-a-real-endpoint"]];
  for (const [method, path] of routes) {
    const response = await fetch(API + path, { method });
    assertNoSecret(await response.text(), `${method} ${path}`);
  }
});

test("a refused write names the problem without returning a secret", async () => {
  // Every one of these is a 400, so each exercises a different message the
  // Worker writes by hand — which is where a credential would most plausibly
  // be interpolated by mistake.
  const bodies = ["{}", "not json", '{"track":"t"}', '{"track":"t","source":"s"}'];
  for (const body of bodies) {
    const response = await fetch(API + "/entries", {
      method: "POST",
      headers: { "content-type": "application/json" },
      body,
    });
    assert.equal(response.status, 400, `POST ${body} should be refused`);
    assertNoSecret(await response.text(), `POST ${body}`);
  }
});

test("the D1 database id is an address and may appear; a token may not", async () => {
  // STANDARDS.md rule 9 draws this line explicitly, and wrangler.toml commits
  // the database_id in the open. The test exists to keep the distinction
  // deliberate rather than accidental: if a response ever carries a token
  // alongside it, the patterns above fail first.
  const response = await fetch(API + "/");
  const text = await response.text();
  assertNoSecret(text, "GET /");
  assert.doesNotMatch(text, /2227fde8-a95f-409b-b3b6-3bcb71c83406/,
    "the service root should not volunteer the database id either");
});