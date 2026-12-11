# Example: redteam mode (fictional)

**User:** Redteam: we've decided to rewrite the billing system in-house
instead of renewing the vendor. Attack it.

---

# Council Report: Redteam — in-house billing rewrite

## Recommendation

The decision survives, with two conditions. (Confidence: medium,
disagreement: low)

## Attacks and answers

- **Attack:** Tax rules in 40+ jurisdictions will eat the team. **Defender:**
  Scoped out — the rewrite covers invoicing and dunning only; tax calculation
  stays with a specialist API. **Verdict:** answered, if scope holds.
- **Attack:** Billing bugs are existential; one double-charge incident costs
  more than a year of vendor fees. **Defender:** Shadow-mode for one full
  cycle, diffing every invoice against the vendor before cutover.
  **Verdict:** answered, and now a condition.
- **Attack:** The vendor's price only looks bad because nobody negotiated.
  **Defender:** No counter-evidence offered. **Verdict:** unanswered — get a
  renewal quote before committing; it is the cheapest information available.

## Conditions

1. One full shadow cycle with zero unexplained invoice diffs.
2. A real renewal quote on the table before the rewrite is staffed.

## Minority report

The Skeptic held that condition 2 will quietly kill the project — the quote
will be just good enough to delay, and the team will pay both costs. The
council judged that a governance risk, not a reason to skip the quote.
