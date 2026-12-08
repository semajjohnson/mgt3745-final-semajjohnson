# Real-User Feedback

Report counts, never percentages, when n is under ten. No personal data: roles only.

Three sessions, 2026-11-20, on the deployed build at `semajjohnson.github.io/mgt3745-final-semajjohnson`. Each person was handed the phone cold and asked what they thought it was before being told anything.

The disappointment question asked was: *"How would you feel if you could no longer use The Pool?"* — the three permitted answers being very disappointed, somewhat disappointed, and not disappointed.

| User (role) | Date | Task attempted | What happened | Quote | Disappointment answer |
|---|---|---|---|---|---|
| Friend, casual listener | 2026-11-20 | Describe it cold; add a track and its source | Described it unprompted as a platform for **sharing** music. Added song and artist with no difficulty: 0 add failures. Find task not run. | "Kinda cool" — value comes from sharing music with people on a different platform than you | Somewhat disappointed |
| Brother, casual listener | 2026-11-20 | Describe it cold; add a track and its source; find another user's entry | Described it as a "manual Spotify blend" and said it seemed redundant because Spotify already exists. Added song and artist easily. **Struggled with the mood tag because it is not part of the initial input** — 1 add failure. Found the friend's track unaided: 0 find failures. | "A manual Spotify blend… seems a bit redundant because Spotify exists" | Not disappointed |
| Classmate, music enthusiast (prior interviewee) | 2026-11-20 | Describe it cold; add a track and its source; add a mood tag | Already familiar with the concept, so the cold-open reading is not independent. Described it as a non-algorithmic music sharing platform. Added song and artist easily and mood-tagged without difficulty: 0 add failures. Find task not run. | Using it again "depends heavily on existing users and the network effects there"; wants to share with communities, not only personal friends | Not disappointed |

**Counts.** Add failures: 1 of 3 users. Find failures: 0, but the find task only ran with one person. Mood tagging: 1 struggled, 1 succeeded, 1 not attempted. Disappointment: **0 very disappointed, 1 somewhat disappointed, 2 not disappointed.**

## What these sessions actually found

**Nobody would be disappointed to lose it.** Zero of three answered very disappointed, which is the only answer the Sean Ellis question treats as a signal of fit. Three is far too few to make that a verdict, and the direction is unambiguous all the same: one person would mind somewhat and two would not mind at all. Recorded here rather than left to be inferred from the table.

**The person most enthusiastic about the idea was one of the two who would not mind losing it.** The classmate is a musician, a prior interviewee, and the only user who arrived already understanding the concept — and they answered not disappointed. Their explanation is in the same row: using it again "depends heavily on existing users and the network effects there." That is not indifference to the idea, it is a judgment that the idea does not work at this size. It is the most informative answer in the three sessions, because it separates liking the concept from wanting the product as it stands.

**All three described a product that is not the one specified.** Independently, and in their own words, each framed it as *sharing* music with other people: a platform for sharing, a manual Spotify blend, a non-algorithmic sharing platform. `PROJECT.md` scoped a personal pool of tracks a listener was recommended, and `ADR-002` recorded the pool as single-user by design. Nobody described a personal archive. This is the strongest finding in the three sessions and it is about the framing, not the interface. [ADR-003](ADR-003.md) exists because of it, and `PROJECT.md` and `USERS.md` were rewritten on 2026-12-08 to describe a shared pool.

**The strongest objection came from the person closest to the mainstream use case.** The brother's "redundant because Spotify exists" is the competitor claim PROJECT.md does not currently answer. Spotify Blend produces a shared playlist algorithmically; the pool's claim is that the *person attached to a track* is the part worth keeping, and Blend does not keep it. That distinction is clear in the specification and invisible in the product.

**Cross-platform value was volunteered, not prompted.** The friend said the value is sharing with people on a different platform than you. ADR-001 chose no platform dependency because two interviewees were on incompatible services; a user independently named the same gap as the reason to use it. That is the ADR's rationale confirmed from the outside, arriving as a *sharing* benefit rather than a capture one.

**Network effects were raised as a precondition, not a nice-to-have.** The classmate's answer to whether they would use it again was conditional on other users existing. ADR-003 names the pool as shared but delivers one global pool rather than communities, and says plainly that this does not give the classmate what they asked for.

**Mood tagging failed once, for a structural reason.** It is a second step after the entry is saved rather than a field in the initial input. The one user who did not already know the product could not find it. The two who succeeded were the classmate, who knew the concept, and the friend, who was not asked. [DECISION-001](DECISION-001.md) resolved to move mood tagging into the initial input in response.

## Limitations of these sessions

- **The pool these users were handed was mostly test data.** Measured 2026-12-08: 14 of 27 rows in the production database are eval artifacts and only 5 undismissed rows are real, one of which is my own placeholder. So the brother's "redundant because Spotify exists" was a judgment made against roughly four genuine entries. Every reaction recorded above was a reaction to a near-empty pool, and the classmate's network-effects point is partly a description of what they were looking at. Recorded in [DDR-007](DDR-007.md).
- **Three answers is not a product-market-fit reading.** The Sean Ellis question is normally run at n of 40 or more. Zero very-disappointed out of three is a direction, not a measurement, and it would be dishonest to present it as either a pass or a refutation.
- **The find task ran with one of three users.** DECISION-001's threshold compares add failures against find failures, and the find side rests on a single observation.
- **Row counts were not taken before and after**, so the guardrail in `PROJECT.md` — no entry is ever lost — is unverified for these sessions specifically, though it passed cleanly when checked on 2026-12-08.
- **One of three had seen the concept before.** The classmate is a prior interviewee, so their cold-open description is not independent evidence that a stranger understands the product. Two of three readings are independent.
- **All three are people I know.** None found the product on their own or came to it with a problem they were already trying to solve.
- **The sessions ran against a pool that did not say it was shared.** The notice in the interface stating that everyone sees everything was added on 2026-12-01, nine days after these sessions. All three users were adding other people's names to a database without being told who could read it.