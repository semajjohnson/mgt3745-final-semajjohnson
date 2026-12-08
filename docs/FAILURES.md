# FAILURES.md

What went wrong, what a tool got wrong, what I almost shipped.

Moved here from `context/curiosity/` on 2026-12-08, where Audit 1 recorded it as the one file in that directory worth keeping and also as a file nobody read. It is linked from the README now so that it has a reader. The five sibling files were deleted unchanged: none of them had a word added to the template text.

## 2026-09-22 — A forwarded port with nothing behind it

**What broke:** the Codespace page returned `HTTP ERROR 401` no matter what I did. I assumed it was a permissions problem and switched port 5500 from Private to Public, which changed nothing.

**What I tried:** reopening from the Ports tab, checking I was signed into the right GitHub account, then making the port public.

**What I learned:** the Ports tab showed nothing under "Running Process." The port was a forwarding rule pointing at a server that was never started — Live Server had not installed.

## 2026-09-23 — Deploy refused until I verified an email

**What broke:** `npx wrangler deploy` uploaded the Worker, registered the subdomain, then failed with `You need to verify your email address to use Workers [code: 10034]`.

**What I tried:** nothing, at first — I read the error.

**What I learned:** this one was worth recording precisely because it was not a code problem. The account I had created minutes earlier was not yet a usable account, and no amount of reading `worker.js` would have found that. It is also the first time a vendor's terms blocked my work directly, which is the kind of dependency TOOLS.md exists to make visible: my deploy pipeline runs on a free personal Cloudflare account I have no contract with.

## 2026-09-23 — A test that silently did not run

**What broke:** I loaded the page with `?apidown` to test the failed-response path, and the page loaded normally. I reported it as working.

**What I tried:** I read the terminal output, which showed `GET /?apidown` and a 404 for `favicon.ico`, and mistook the server log for the browser console.

**What I learned:** two mistakes stacked. The flag in `app.js` is `apiDown`, and `URLSearchParams.has()` is case-sensitive, so `?apidown` matched nothing and the page never entered the failure path. And the terminal running the static server is not the browser console; it reports which files were requested, not what my JavaScript did. A test that passes without running is worse than a test that fails, because it produces a verification row that looks like evidence. This is why the verification table records observed results rather than expected ones.

## 2026-11-03 — A test file the runner never matched

**What broke:** `evals/pool.test.mjs` was named in EVALS.md as the evidence for three acceptance rows. `package.json` globs `evals/**/*.test.js`, so a `.mjs` file was skipped silently rather than failing loudly.

**What I tried:** nothing; the Audit 1 fact-gathering pass found it by comparing EVALS.md against `package.json` rather than by running anything.

**What I learned:** the same failure as 2026-09-23 in a different costume, and I had already written that entry. A skipped test reports nothing, so the scaffold went on citing passing evidence that was never executed. The references were not corrected until 2026-12-08, five weeks after the audit found them, which makes this two failures: the glob, and the five weeks.

## 2026-12-01 — A live API token executed as a shell command

**What broke:** `read -rs CLOUDFLARE_API_TOKEN` prints nothing at all, so it is indistinguishable from a hung process. A newline ahead of the paste ended the read with an empty value, the shell printed a fresh prompt, and the token went to bash as a command — landing in shell history and scrollback.

**What I tried:** pasting again, which is how the problem was found rather than fixed.

**What I learned:** this is the third credential-handling failure on this project, after 2026-11-10 and one earlier the same afternoon, and all three happened under time pressure rather than through carelessness about security. The fix is mechanical and not a matter of being more careful: `read -rsp "token: "` prints a prompt, so the waiting state is visible. Recorded as P9 in STANDARDS.md.

## 2026-12-01 — A green test suite against code that was not deployed

**What broke:** after making `added_by` required in the Worker, `npm test` returned seven passes. Four of them should have failed. I had changed the code and the suite agreed with me, which felt like confirmation.

**What I tried:** reading the test names and believing them.

**What I learned:** the deploy had failed, and the only visible symptom was that a chained `cd ..` had not run — so the prompt was in the wrong directory and the tests had hit the old Worker. **A passing suite is not evidence that the code under test is the code deployed.** The suite tests a URL, not a working copy. This is the third entry in this file about a check that reported success without running, and the first where the check ran correctly against the wrong thing.

## 2026-12-08 — An audit reported a commentary as the rule

**What broke:** `SKILLS.md`, `EVALS.md`'s error analysis and `DDR-005` all conclude that STANDARDS.md needs an explicit prohibition list — no new storage mechanisms, no external origins, no dependencies. Audit 1 reported Rule 2 as already forbidding libraries, CDN scripts and outside API calls, and concluded the build obeyed it. Rule 2 says nothing of the kind; the prohibition appeared only in a Split Test paragraph that *described* Rule 2 as saying it.

**What I tried:** writing the conclusion down four times across three documents, and twice reporting it as implemented. `docs/SELF-REVIEW.md` repeated the same false claim on the morning of 2026-12-08 before Audit 2 caught it that afternoon.

**What I learned:** an audit that reads a file's commentary about itself is not auditing the file. The check that found it was mechanical and took one command — print the rules and look for a prohibition — and it was available on 2026-11-03. The list is now P1 through P9 in STANDARDS.md, each citing the DDR finding that produced it, which is the first version of it that cannot be mistaken for present when it is absent.

**The pattern across this whole file.** Five of these eight entries are a check that reported success without actually checking: a port with no process, a case-sensitive flag, a glob that matched nothing, a suite pointed at stale code, and an audit reading a parenthetical. Only one of the eight is a bug in the product. The rest are failures of verification, which is the thing this project is ostensibly about.
