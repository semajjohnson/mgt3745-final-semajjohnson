---
tokens:
  color:
    text:        { $type: color, $value: "#172B40" }
    muted:       { $type: color, $value: "#46586B" }
    surface:     { $type: color, $value: "#F7F9FB" }
    primary:     { $type: color, $value: "#123552" }
    on-primary:  { $type: color, $value: "#FFFFFF" }
    accent:      { $type: color, $value: "#B16D00" }
    error:       { $type: color, $value: "#922020" }
    success:     { $type: color, $value: "#1D4D2B" }
    chip:        { $type: color, $value: "#E4EBF1" }
  font:
    body:        { $type: fontFamily, $value: ["Arial", "Helvetica", "sans-serif"] }
    size-min:    { $type: dimension, $value: "14px" }
  space:
    unit:        { $type: dimension, $value: "8px" }
  radius:
    card:        { $type: dimension, $value: "4px" }
  measure:
    max:         { $type: dimension, $value: "44rem" }
  target:
    min:         { $type: dimension, $value: "44px" }
---

# Design rationale

Written 2026-12-08, closing the Audit 1 verdict that found this file an untouched template stub for five weeks.

**What this file is not.** [STYLE.md](STYLE.md) already holds every token with its measured contrast ratio and a sentence of rationale each, plus three refusals and the admired and resented sources behind them. Restating that here would create two files answering one question, which is the defect Audit 1 raised against CLAUDE.md and AGENTS.md. The tokens above are duplicated only as the machine-readable form the brief asks for; **STYLE.md is the source of truth and this file is repaired to match it**, in the same relation STANDARDS.md has to CLAUDE.md.

What this file covers is the part STYLE.md does not: the states a component can be in, and the one token the template asked about that this project deliberately does not have.

## There is no warning token, and that is a decision

The template stub asks: *"Where warning may appear and where it may not."* This interface has no `warning` color and never did. The reason is in the two tokens it does have.

`error` and `success` are paired at similar darkness because, as STYLE.md puts it, "being told why an entry was refused is information, not an alarm." Every refusal in The Pool is immediate, reversible, and caused by something the user just typed: a missing source name, a label over thirty characters, a duplicate pair. The user retypes and continues. A warning state exists for consequences that are *about to* happen or that the user cannot undo, and until 2026-12-01 this product had none.

**ADR-003 created one.** The pool became one shared pool with no access control, which means a user typing another person's name into the form is publishing it to anyone with the URL, and there is no route to removal. That is the first thing in this product a user should be cautious about before acting rather than informed about after. It is also not an error: nothing has gone wrong, and styling it like a rejection would be wrong in the other direction.

So the state the interface needed was not warning but **disclosure** — permanent, calm, and read before the form rather than after a failure.

## The disclosure state

`index.html` gained one line above the form on 2026-12-01:

> This is one shared pool. Everyone who opens this page sees every entry, including any name you type.

It was given the class `.notice` and **no rule existed for it**, so for a week the single line in this product that discloses its privacy exposure rendered as ordinary body text indistinguishable from the lede above it. Found by [SELF-REVIEW.md](../docs/SELF-REVIEW.md) and listed as a known defect in the README. The rule below closes it.

```css
/* The shared-pool disclosure (ADR-003). Not an error: nothing has gone wrong.
   Distinguished by a tinted surface and an accent rule rather than by color
   alone, since every state in this interface carries words (STYLE.md refusal 1). */
.notice {
  margin: calc(var(--space-unit) * 2) 0 calc(var(--space-unit) * 3);
  padding: var(--space-unit) calc(var(--space-unit) * 1.5);
  border-left: calc(var(--space-unit) * 0.5) solid var(--color-accent);
  border-radius: var(--radius);
  background: var(--color-chip);
  color: var(--color-text);
}
```

**No new token was added**, and that is the point of the rule's shape. It reuses `color-chip` as its surface and `color-accent` for the rule down its left edge. Two reasons, both already written down elsewhere in this scaffold:

- `color-text` on `color-chip` is **11.99:1**, already measured in STYLE.md for label chips. A new background would have needed a new contrast measurement and would have been a second decision with nothing behind it, which is the reason STYLE.md gives for having exactly one corner radius.
- `color-accent` measures 3.93:1 and STYLE.md restricts it to non-text use. A border is not text. Using it here keeps the restriction intact while giving the disclosure the one warm note on an otherwise cool page, so the eye lands on it before the form.

## Component states

Every state below is in `styles.css` today except where the last column says otherwise. Listed because a state nobody wrote down is a state a delegated tool will invent.

| Component | States that exist | How each is signalled | Gap |
|---|---|---|---|
| Text input | default, focus, invalid | `aria-invalid="true"` draws a 2px `color-error` border; focus uses the accent outline | No disabled state; nothing in the product disables an input |
| Add to pool button | default, focus, hover | `color-primary` fill with `color-on-primary` text, 44px minimum height | **No pending state.** The button does not change while the POST is in flight, so a slow network looks like a dead button |
| Dismiss button | default, focus | Words, never an icon (STYLE.md refusal 2) | No confirmation step, and dismissal is permanent for that pair (A7) |
| Form error | present, absent | `role="alert"`, `color-error`, always with words | — |
| Save status | present, absent | `role="status"`, `aria-live="polite"` | — |
| Label chip | default, with remove control | `color-chip` surface, `color-text` at 11.99:1 | — |
| Filter button | default, active | `aria-pressed` | Active state is announced but not visually distinct beyond the button's own styling |
| Shared-pool disclosure | permanent | Tinted surface and accent rule, above the form | Rule added 2026-12-08; absent for the seven days before that |
| Empty pool | nothing added, nothing matching a filter | Two different sentences | — |
| Server unreachable | present | The page says so rather than failing silently; verified 2026-12-08 by removing CORS ([DDR-006](../docs/DDR-006.md)) | — |

## What is not designed

- **The pending state on submit.** The clearest remaining gap. A user on a slow connection has no feedback between tapping Add to pool and the list refreshing, and the one thing this product promises is that nothing is lost.
- **Anything at scale.** Every decision here assumes a pool a person can read in one screen. ADR-003's third reversal trigger puts that at a few hundred entries. At that size the single global list, the filter row, and the 44rem measure all stop working, and none of them has a designed answer.
- **Dark mode.** No `prefers-color-scheme` block exists. Not an oversight to fix now; recorded so it is not mistaken for one.
- **The 500 error state.** `styles.css` would render it through `#form-error` like any other failure, but the path has never been triggered, so the state has never been seen. Still CANNOT TEST YET in the verification table.