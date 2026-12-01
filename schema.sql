-- schema.sql
-- One row per recommendation: a track, the person it came from, and the
-- person who added it to the shared pool. Those are different people and
-- that difference is the product (ADR-003).
-- Labels live in their own table, keyed to the entry row rather than to the
-- track text, so two tracks sharing a title cannot collide (A10).
CREATE TABLE IF NOT EXISTS entries (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  track TEXT NOT NULL,
  source TEXT NOT NULL,
  dismissed INTEGER NOT NULL DEFAULT 0,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP,
  added_by TEXT
);

CREATE TABLE IF NOT EXISTS labels (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  entry_id INTEGER NOT NULL,
  label TEXT NOT NULL,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (entry_id, label)
);