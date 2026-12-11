# Example: quick mode (fictional)

**User:** Council, quick: Postgres or SQLite for a single-user desktop app?

---

# Council Report: Postgres or SQLite for a single-user desktop app?

## Recommendation

SQLite. (Confidence: high, disagreement: none)

## Why

- All three voices converged in the blind round: single writer, local-first,
  zero ops budget. The critique round found no material flaw.
- The Skeptic's backup concern is answered by WAL mode plus file copy; the
  Analyst confirmed the data volume is orders of magnitude below SQLite's
  comfort zone.

## Conditions

- Revisit if multi-device sync or a second concurrent writer enters the
  roadmap.

## Minority report

None. The council converged; per protocol, this report stays short.

## What would change this conclusion

A sync requirement within 12 months, or concurrent writers.
