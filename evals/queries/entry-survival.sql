-- entry-survival.sql
--
-- The outcome measure from context/PROJECT.md:
--   "Of the entries a listener adds in their first session, at least half are
--    still in the pool and not dismissed two weeks later."
--
-- And the guardrail from the same file:
--   "No entry is ever lost."
--
-- Run against the deployed database:
--   npx wrangler d1 execute mgt3745-entries --remote --file=evals/queries/entry-survival.sql
--
-- Local copy instead of production:
--   npx wrangler d1 execute mgt3745-entries --local --file=evals/queries/entry-survival.sql
--
-- WHY THE eval-% EXCLUSION. The code evals write to the production database and
-- dismiss rather than delete, by the same A7 design that makes dismissal
-- enforceable. Measured 2026-12-08: 14 of 27 rows are eval artifacts. Without
-- excluding them the outcome measure reports mostly on test rows, which survive
-- trivially because nothing dismisses them but their own test run. Queries 0, 1
-- and 3 exclude them. Query 2 does not, because the guardrail is about the
-- table never losing data and a deleted eval row is still a deleted row.
-- Recorded in docs/DDR-007.md.

-- 0. CENSUS. Run this first; every number below depends on it. Quote no figure
--    from query 1 without reporting real_live alongside it.
SELECT
  COUNT(*)                                                                   AS rows_total,
  SUM(CASE WHEN track LIKE 'eval-%' THEN 1 ELSE 0 END)                       AS eval_rows,
  SUM(CASE WHEN track NOT LIKE 'eval-%' THEN 1 ELSE 0 END)                   AS real_rows,
  SUM(CASE WHEN track NOT LIKE 'eval-%' AND dismissed = 0 THEN 1 ELSE 0 END) AS real_live,
  SUM(CASE WHEN track NOT LIKE 'eval-%' AND added_by IS NULL THEN 1 ELSE 0 END) AS real_unattributed
FROM entries;

-- 1. OUTCOME. Survival by the day an entry was added, counting only days that
--    are already more than fourteen days old, because a younger entry has not
--    had the chance to fail the test yet. Counts, never percentages: n is small
--    and docs/FEEDBACK.md says so.
SELECT
  date(created_at)                                   AS added_on,
  COUNT(*)                                           AS added,
  SUM(CASE WHEN dismissed = 0 THEN 1 ELSE 0 END)     AS still_in_pool,
  SUM(CASE WHEN dismissed = 1 THEN 1 ELSE 0 END)     AS dismissed,
  CASE
    WHEN SUM(CASE WHEN dismissed = 0 THEN 1 ELSE 0 END) * 2 >= COUNT(*)
    THEN 'meets the measure'
    ELSE 'below half'
  END                                                AS verdict
FROM entries
WHERE track NOT LIKE 'eval-%'
  AND created_at <= datetime('now', '-14 days')
GROUP BY date(created_at)
ORDER BY added_on;

-- 2. GUARDRAIL. Total rows, and the id range. Run before and after any session
--    or migration; the totals must match and max_id must only ever grow.
--    A gap between row_count and the id range is deleted rows, which this
--    product never does: entries are dismissed, not removed.
SELECT
  COUNT(*)                AS row_count,
  MIN(id)                 AS min_id,
  MAX(id)                 AS max_id,
  MAX(id) - MIN(id) + 1   AS id_span,
  CASE
    WHEN COUNT(*) = MAX(id) - MIN(id) + 1 THEN 'no rows deleted'
    ELSE 'GAP: rows have been deleted'
  END                     AS guardrail
FROM entries;

-- 3. LEADING INDICATOR. "At least one return visit within seven days of a
--    listener's first entry," measured by a second cluster of created_at values
--    for the same listener.
--
--    ADR-003's added_by column landed 2026-12-01, so this measure became
--    answerable on that date and NOT BEFORE. Existing rows were not backfilled,
--    so no listener who used the pool during the 2026-11-20 sessions appears
--    here at all. An empty result means there are no attributed entries yet; it
--    does not mean nobody returned. Per-listener behaviour is measurable from
--    the next cohort onward and is not measurable retrospectively.
--
--    Grouped on LOWER(added_by) because added_by is a self-reported text field,
--    exactly like source, and is attribution rather than identity: two
--    spellings of one name are two listeners here, and two people sharing a
--    first name are one. ADR-003 says so in its Decision; it is a limit of the
--    measure, not a bug in the query.
SELECT
  added_by                                                                AS listener,
  COUNT(*)                                                                AS entries,
  COUNT(DISTINCT date(created_at))                                        AS distinct_days,
  MIN(date(created_at))                                                   AS first_entry,
  MAX(date(created_at))                                                   AS last_entry,
  CAST(julianday(MAX(created_at)) - julianday(MIN(created_at)) AS INTEGER) AS days_between,
  CASE
    WHEN COUNT(DISTINCT date(created_at)) >= 2
     AND julianday(MAX(created_at)) - julianday(MIN(created_at)) <= 7
    THEN 'returned within seven days'
    ELSE 'no return yet'
  END                                                                     AS indicator
FROM entries
WHERE added_by IS NOT NULL
  AND track NOT LIKE 'eval-%'
GROUP BY LOWER(added_by)
ORDER BY entries DESC;

-- 3b. The pool-wide fallback that query 3 replaced, kept because it is the only
--     return signal that covers the rows predating added_by. Weak: it shows
--     whether entries cluster on more than one day, for nobody in particular.
SELECT
  COUNT(DISTINCT date(created_at)) AS distinct_days_with_entries,
  MIN(date(created_at))            AS first_day,
  MAX(date(created_at))            AS last_day
FROM entries
WHERE track NOT LIKE 'eval-%';
