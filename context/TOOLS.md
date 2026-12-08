# TOOLS.md

The ledger of Trust Boundary crossings. One row per external service this
repository depends on. Read by the agent on every task, so keep it short: a
service not in use does not belong here.

Never put a credential in this file. A key, token, or password anywhere in
the repository is graded as a security failure regardless of the rest.

Rings, limits, and exits come from `docs/SOURCING-AUDIT.md`, Audit 1, dated 2026-11-12. **Checked on** dates were refreshed on 2026-12-08 for every tool actually used that day; rows still reading November were not re-verified and say so. The crossing statements below the table are the longer-form record: each answers in one first-person sentence what crosses, to whom, and who is accountable.

## The ledger

| Tool | Purpose | Ring | Checked on | Limit or price | Exit |
|---|---|---|---|---|---|
| Cloudflare Workers | Runs the API that answers GET and POST for the pool | Adopt | 2026-12-08 | Free plan: 100,000 requests/day, 10 ms CPU per request. Paid: $0.30 per million requests | Rewrite the five routes for another runtime and repoint `apiBase` in `app.js`. 6 to 10 hours. **Untested.** |
| Cloudflare D1 | The SQL database holding pool entries, source names, adder names, and mood labels | **Trial** | 2026-12-08 | Free plan: 5M rows read/day, 100,000 rows written/day, 5 GB storage, 10 databases per account | `npx wrangler d1 export mgt3745-entries --remote --output=backup.sql`, then load the dump into SQLite or Turso. 4 to 6 hours. **Tested 2026-11-10.** |
| GitHub, repository and Codespaces | Hosts the repository and the development environment, and serves the static files via Pages | Adopt | 2026-12-08 | Free plan, public repository. Codespaces hours capped monthly | `git remote set-url` to any host; any static host for the three front-end files. 1 to 2 hours. |
| wrangler (npm) | Creates the D1 database, deploys the Worker, runs exports | Adopt | 2026-12-08 | Free, MIT OR Apache-2.0. Pinned to `4.160.0`; upstream is `4.171.1` as of 2026-12-08 and the pin is deliberate | Deploy through the Cloudflare dashboard instead, or leave when Cloudflare leaves. |
| 35 transitive npm packages | Pulled in by wrangler; `workerd` is the runtime the deployed Worker executes on | Adopt | 2026-11-12 — **not re-counted for Audit 2** | Free | They leave when wrangler leaves. No exit of their own. |
| GitHub Copilot | Code suggestions inside the Codespace | **Assess** | 2026-12-08 | Free for verified students | Delete `.github/copilot-instructions.md` and this row. Under 1 hour. Nothing depends on it. |
| bolt.new (StackBlitz) | Built the mood-label feature delegated in HW5 | **Hold** | 2026-12-08 | Token-limited free tier | Already exited. Nothing in the build depends on it. It retains a copy of FEATURES.md that I cannot delete. |
| Google AI Studio (Gemini) | Built the same feature for the HW5 comparison | **Hold** | 2026-11-12 — **not re-verified** | Rate-limited free tier | Already exited. Nothing it produced is in the build. Same retained-specification caveat. |
| Claude | Drafted the scaffold audits, all three ADRs, the sourcing audit, most prose in `docs/`, **and the `added_by` code that runs in production** | Adopt | 2026-12-08 | Session-limited | Text it produced is committed and reviewed. Code it produced is deployed, so the exit is no longer free: see [DDR-007](../docs/DDR-007.md). |

**Not in this ledger, confirmed rather than assumed.** No CDN scripts: `grep -rn "<script src=" *.html` returns nothing. No model at runtime: `worker/src/index.js` makes no outbound request and the project holds no API key. The course template shipped a Gemini proxy; it was deleted in the port commit because FEATURES.md classifies algorithmic suggestion as Reverse.

## Crossing statements

**Cloudflare Workers.** Every track and person's name a user types crosses from their browser to Cloudflare, a vendor I have a free personal account with and no contract or data-processing agreement; I am accountable for what gets sent, and Cloudflare is accountable only for running the code I deployed. **The crossing is one-way only in the browser.** Removing the Worker's CORS headers on 2026-12-08 stopped the deployed page from reading its own API and did not stop `curl`, which returned 200 and every row — so CORS restricts my page, not the data, and anything that can make an HTTP request has had read access since September ([DDR-006](../docs/DDR-006.md)). It also receives request metadata I did not choose to send: IP address, user agent, timing, and the paths called. Credentials: a Cloudflare OAuth token from `wrangler login` stored in the Codespace at `~/.config/.wrangler`, never in the repository. The `database_id` in `worker/wrangler.toml` is an identifier, not a secret.

**Cloudflare D1.** The names of real people my users were recommended music by are stored in a table on Cloudflare's machines that I can read at any time, alongside labels describing how those recommendations felt; the people named never consented, and I am the only one accountable for that. Reached through the `DB` binding; there is no connection string or password anywhere. This is why the ring is Trial rather than Adopt: it works and the data exports cleanly, but there is still no route for a named person to be removed.

**GitHub and Codespaces.** My coursework and the tokens I create while working cross to GitHub, a vendor Georgia Tech has a relationship with but I do not; I am accountable for what I commit, and a credential pasted into a file would be my failure, not theirs. On 2026-11-10 I pasted a live Cloudflare API token into a chat window while testing the D1 exit and had to roll it. The token never entered the repository, but the near miss is recorded here because this row is where it would have landed.

**wrangler.** My whole Worker and schema cross to Cloudflare through an npm package maintained by Cloudflare and its dependency tree, and I am accountable for a supply chain I have not read. One npm publishing account, `wrangler-publisher <workers-devprod@cloudflare.com>`, controls every release. Pinned to `4.160.0` on 2026-11-12 after an unpinned run on 2026-11-10 fetched a build published thirteen hours earlier. A second crossing I did not anticipate: deploying requires an API token scoped to **both** D1 Edit and Workers Scripts Edit, and a correctly narrow D1-only token was refused on the deploy twice, on 2026-12-01 and 2026-12-08. The recovery on 2026-12-01 was a dashboard preset carrying roughly 200 permissions including account-wide read and Account API Tokens Read. Least privilege failed at the moment of use and the fix was broader than the original.

**GitHub Copilot.** The code and instruction files I have open cross to Copilot as prompt context whenever I type, and I am accountable for anything it suggests that I accept. No DDR in this repository cites it for final-project work, which is why the ring is Assess: it has read access to everything and no recorded use.

**bolt.new.** My specification and page source crossed to StackBlitz, a vendor I have a free account with and nothing beyond its terms of service, and I am accountable both for what I sent and for what it sent back — **eighteen** unused dependencies, corrected from a recorded nine when the archive was recounted on 2026-12-01, and Google Fonts loaded from two external origins, which I caught in review and removed before integrating. One of the eighteen was a Supabase client, arriving in a project whose entire storage decision is D1.

**Google AI Studio.** The same specification crossed a second time, to Google, for one comparison run; none of its output was integrated, and I am accountable for having sent the same material to two vendors to learn one thing.

**Claude.** The contents of this public repository cross to Anthropic when I delegate, along with the course briefs, and since 2026-12-01 what comes back includes code that runs in production rather than only text. Nothing about a real person crosses beyond what is already public here. On 2026-11-10 a live Cloudflare API token crossed in a chat window and was rolled; that is recorded here because this row is where it happened. Recorded in DDR-001 through DDR-007, each with the verification performed — and in [DDR-007](../docs/DDR-007.md)'s Outcome, a delegation decision that was committed and then not followed.

## Revisit triggers

- ~~A second person uses the pool.~~ **Fired.** Three people used one pool on 2026-11-20 and [ADR-003](../docs/ADR-003.md) answered it on 2026-12-01. Every row above now assumes a shared pool with no access control.
- The free tier stops covering it — D1 row limits or Worker request limits — since every row above assumes a free personal account with no contract behind it.
- Someone named in the pool asks to be removed. The D1 row records a person who never agreed to be recorded, and I have no process for that. This is the trigger I am least prepared for.
- Cloudflare changes terms, or wrangler's telemetry or dependencies change what gets sent.
- Any credential moves out of the Codespace, for example into a GitHub Action or onto a laptop.
- A delegated build returns code that calls an origin not listed here. bolt.new's HW5 output added Google Fonts from two Google domains; it was caught by reading the file rather than by any process, which is the gap this trigger exists to close.
- A token wider than D1 Edit plus Workers Scripts Edit is created, or one outlives the task it was made for. Three credential-handling failures so far, all under time pressure.
- ~~**Audit 2 is due in the final-iteration window, December 9 to 14.**~~ **Done 2026-12-08**, see [docs/AUDIT.md](../docs/AUDIT.md). Two rows above were not re-verified and are marked as such.