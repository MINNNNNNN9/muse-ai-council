# Example: pre-mortem mode (fictional)

**User:** Pre-mortem: we're launching our paid tier next month. Assume it
failed. Tell me how.

---

# Council Report: Pre-mortem — paid tier launch

## Recommendation

Delay launch by one cycle to fix onboarding drop-off first; the failure
stories converged there, not on pricing. (Confidence: medium,
disagreement: low)

## The failure stories

- **Advocate's story:** Launch went fine; churn killed it. Users paid, hit
  the empty-state wall in week one, and cancelled before the second invoice.
- **Skeptic's story:** Support drowned. Paying users expect answers in hours;
  a two-person team answered in days, and refunds became the product.
- **Analyst's story:** Conversion math never closed. At observed free-to-paid
  rates, the tier needed 3× the current traffic to cover its own support
  cost.

## Preventable causes, ranked

1. Onboarding assumes knowledge new users don't have. (Fixable in one cycle.)
2. No support SLA decision made before charging money. (Decide, then launch.)
3. Pricing set from hope, not from the funnel. (Instrument first.)

## Early warning signs to watch

- Week-one activation below 40% of paid signups.
- Support first-response time over 8 hours.
- Refund requests mentioning "didn't use it" more than "too expensive."

## Minority report

The Advocate argued shipping on schedule still wins: a flawed launch teaches
faster than a delayed one. The council judged the support-SLA gap a trust
risk that learning speed does not offset.
