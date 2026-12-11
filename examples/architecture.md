# Example: architecture preset (fictional)

**User:** Architecture preset: monolith or microservices for our 8-person
team's next product? Launch in 5 months, unknown scale.

---

# Council Report: Monolith or microservices?

## Recommendation

Modular monolith with hard internal boundaries; extract services only when
a boundary proves it needs independent scaling or deployment.
(Confidence: high, disagreement: low)

## Why

- **Velocity:** One deployable, one repo, local calls. The team ships
  features instead of platform.
- **Reliability:** Microservices trade in-process failures for network
  failures the team has never operated. Unknown scale is an argument for
  simplicity, not distribution.
- **Cost:** Build + run + migrate-away all favor the monolith at this team
  size; the expensive direction is splitting too early, not too late.

## Conditions

- Module boundaries enforced in CI (no cross-module imports except through
  public interfaces), so extraction stays possible.
- Revisit when one module's load or deploy cadence clearly diverges.

## Minority report

Velocity argued for two services from day one — API and workers — because
background jobs already have a different scaling shape. The council
accepted the observation and folded it in: workers run as a separate
process from the same codebase.
