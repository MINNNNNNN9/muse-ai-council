# Example: security preset (fictional)

**User:** Security preset: can we ship magic-link login next week?
Constraints: no passwords stored, links expire fast, support can revoke.

---

# Council Report: Ship magic-link login next week?

## Recommendation

Ship, with the three conditions below as launch blockers.
(Confidence: medium, disagreement: low)

## Why

- **Attacker:** The weak points are link forwarding, inbox compromise, and
  token replay. All three are bounded by single-use, short expiry, and
  device binding — none were in the original plan.
- **Defender:** No passwords stored removes the credential-stuffing class
  entirely; revocation is a token denylist check support already has the
  tooling for.
- **Auditor:** Audit logging of link issuance and redemption is required
  for incident response and was missing from the spec.

## Conditions

1. Links single-use, 10-minute expiry, bound to the requesting browser.
2. Issuance and redemption logged; support revocation tested before launch.
3. Rate limits per address and per IP, with alerting on spikes.

## Minority report

Attacker held that email is the weakest link and passkeys should leapfrog
magic links entirely. The council agreed on direction, disagreed on
sequencing: magic links now, passkeys next quarter.
