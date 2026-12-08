# SKILLS.md

Status: ACTIVE. Last reviewed 2026-12-08 (Audit 2).

## 1. Fetch with on-page error display

A reusable pattern for any call to the Worker. Every path that can fail tells the user on the page, and nothing updates the visible state until the server confirms.

```js
async function callApi(path, options) {
  try {
    const response = await fetch(apiBase + path, options);
    if (!response.ok) {
      // The Worker's 400 messages name the problem, so they are shown as written.
      showError(await response.text());
      return null;
    }
    return response;
  } catch {
    showError('Could not reach the server. Nothing was saved.');
    return null;
  }
}
```

Three rules it encodes: a failed network call and a failed response are different cases and need different messages; the server's own message is shown verbatim rather than replaced with a generic one; and the caller checks the return value before touching what the user sees. To apply it, write the server's validation first so there is a message worth displaying.

## 2. Delegation guidance: state the prohibitions, not just the goal

What to put in the prompt: the acceptance rows with their IDs, the standards file, the style file, and the existing source files. Tools follow numbered rules well — bolt cited acceptance row A13 by number in a comment it wrote itself.

What to check first, in this order: where new state is stored, what came back in `package.json`, and what external origins the HTML now calls. All three are findable in under five minutes and all three are where the real problems were.

What a tool reliably gets wrong: anything a file never forbade. bolt put new state in `localStorage` because no file said new state must live in D1; it loaded Google Fonts because the font names were in STYLE.md and the refusal against external origins was in a prose section it did not treat as binding; it returned eighteen unused dependencies — recorded as nine until the committed archive was recounted on 2026-12-01 — because its own starter template, `bolt-vite-react-ts`, defaults to React and Tailwind regardless of the task.

The lesson for next time: a specification that says what to build transmits well, and a specification that assumes what not to build does not transmit at all. Before the next delegation, STANDARDS.md gets an explicit prohibition list — no new storage mechanisms, no external origins, no dependencies — because the tool will follow it and will not infer it.

**Follow-through, added 2026-12-08.** That list was written four times as a conclusion — here, twice in EVALS.md's error analysis, and at the end of DDR-005 — and implemented zero times. Audit 1 reported it as already present in STANDARDS.md Rule 2; Rule 2 says nothing of the kind, and Audit 1 had read a parenthetical *describing* Rule 2 and reported it as the rule. Audit 2 caught that on 2026-12-08 and the list now exists as **P1 through P9 in [STANDARDS.md](STANDARDS.md)**, each prohibition citing the DDR finding that produced it. Recording the five-week gap rather than quietly closing it: a recommendation written down is not a recommendation implemented, and two audits in a row said otherwise.

## 3. Verification: a check that reports success without running

The most frequent failure in this project is not a bug. It is a check that passes because it never ran, and it has happened five times in three months, recorded in [docs/FAILURES.md](../docs/FAILURES.md).

The five shapes it has taken:

- A forwarded port with no process behind it, which looked like a permissions error.
- `?apidown` instead of `?apiDown` — `URLSearchParams.has()` is case-sensitive, so the failure path never ran and the page looked fine.
- `evals/pool.test.mjs` under a glob matching `*.test.js`, skipped silently while EVALS.md cited it as evidence for three acceptance rows.
- Nine evals green against a Worker that had not been redeployed, because a chained `cd ..` had not run.
- An audit reading a file's commentary about itself instead of the file.

What they have in common is that **a passing result and an absent result look identical**, and only one of them is evidence. Three questions that would have caught all five, in the order they cost least to ask:

1. Did the thing I am testing actually execute? Look for a count, a timestamp, or a version id — not a green tick.
2. Is the artifact under test the artifact I just changed? A test suite hits a deployed URL, not a working copy.
3. Am I reading the file or something that describes the file?

Applied on 2026-12-08, question 1 is what turned the CORS experiment from an assumption into [DDR-006](../docs/DDR-006.md)'s finding, and question 3 is what found the missing prohibition list.