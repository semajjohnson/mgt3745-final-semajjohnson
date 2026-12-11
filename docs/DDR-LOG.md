# DDR Log

One row per delegation. Ordered by DDR number, which is not chronological: DDR-005 and DDR-006 were written on 2026-10-01 in `mgt3745-hw5` and carried into this repository on 2026-12-01, by which point 001 through 004 were taken. The Date column is the real one.

| DDR | Date | Task | Tool | Net hours | Verified by | Status |
|---|---|---|---|---|---|---|
| [DDR-005](DDR-005.md) | 2026-10-01 | F4, mood and occasion labels, A10–A14: `index.html`, `styles.css`, `app.js` | bolt.new (StackBlitz) | 0.9 | Semaj Johnson II | Complete. Six findings; five fixed before integration, the sixth recorded 2026-12-01. |
| [DDR-006](DDR-006.md) | 2026-10-01 | The Worker, `schema.sql`, and the page's fetch layer, A5–A9 | Claude | ~15 | Semaj Johnson II | Complete. Verification experiment run in two halves, 2026-12-08 and 2026-12-11; both found something. |
| [DDR-001](DDR-001.md) | 2026-11-03 | Audit 1 fact-gathering across the Context Scaffold | Claude (Opus 4.5) | 1.8 | Semaj Johnson II | Complete |
| [DDR-002](DDR-002.md) | 2026-11-05 | Split ADR-001 and ADR-002 into `docs/`; reconstruct the ADR-002 Gate | Claude (Opus 4.5) | 2.2 | Semaj Johnson II | Complete |
| [DDR-003](DDR-003.md) | 2026-11-12 | Sourcing Audit, TOOLS.md rewrite, README | Claude (Opus 4.5) | 2.8 | Semaj Johnson II | Complete |
| [DDR-004](DDR-004.md) | 2026-11-17 | Audit 1 remediations before the milestone check-in | Claude (Opus 4.5) | 1.8 | Semaj Johnson II | Complete |
| [DDR-007](DDR-007.md) | 2026-12-01 | ADR-003's `added_by`: column, Worker handlers, two evals, page | Claude | 1.2 | Semaj Johnson II | Complete. **Committed as a decision not to delegate; the work was delegated anyway, and the Outcome records that rather than amending the decision.** |

**Net hours delegated: about 26.**

Two caveats on that total. DDR-005's 0.9 is measured — 16 minutes of build plus 1 hour 20 minutes of review and integration, against a 2-to-3-hour hand estimate — and its own text says the saving was "real but modest," because delegation moved the hours from writing to checking rather than removing them. DDR-006's ~15 is a counterfactual and the least reliable number here: the comparison is "roughly 5 hours" against "most of a week," and as that DDR says, the saving was not marginal but categorical, the difference between a deployed Worker and no deployment. Read it as an order of magnitude, not a measurement.

**What the split says.** Four of seven delegations produced documents and three produced code, but the three that produced code account for roughly 17 of the 25.7 hours and for essentially everything that runs at the deployed URL. The documentation delegations remain the better-recorded ones, which is the reverse of how it should be, and is why DDR-005 and DDR-006 were carried into this repository rather than left in HW5. DDR-007 is the sharpest version of the same problem: it was written to keep one Must-be change human, committed before the work, and then not followed — so the project has no hand-built Must-be feature and a DDR that documents the failure instead of preventing it.

**Tools used with no DDR.** GitHub Copilot was enabled in the Codespace throughout HW4 and HW5. No suggestion from it was accepted, so there is no delegation to record; that absence is why `docs/SOURCING-AUDIT.md` rings Copilot **Assess** rather than Adopt. Google AI Studio was used in HW6 against the team project and produced nothing in this repository.