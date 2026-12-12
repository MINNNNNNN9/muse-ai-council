# AI Council

Convene a structured three-voice deliberation for decisions that matter, then
deliver one report that shows the conclusion, the disagreement, and the
minority view. Never fake consensus.

## When to use

- The user asks for a council, a second/third opinion, or says "let three AIs
  argue it out" (in any language).
- A decision is expensive, hard to reverse, or contested, and the user wants
  more than one perspective before committing.
- The user wants an existing plan stress-tested from independent angles.

Do not convene for trivia, lookups, or tasks with one verifiable answer.
Answer those directly.

## Intake

Extract from the request, asking only for what is missing and material:

- **Decision**: the exact question, phrased so it can be answered.
- **Context**: background, evidence, options already on the table.
- **Constraints**: budget, deadline, non-negotiables. These get audited later,
  so record them verbatim.
- **Mode**: `quick` (1 critique round), `standard` (default), or `deep`
  (2–3 rounds plus a final item-by-item check).
- **Special modes** (same protocol, different brief):
  - `premortem` — assume the plan already failed a year from now; each voice
    writes the failure story independently, then the council works backward
    to the preventable causes.
  - `redteam` — the decision is already made; all three voices attack it.
    The Advocate seat becomes the Defender and must answer every attack.
  - `tiebreak` — exactly two options, deadlocked. Voices argue both sides in
    Phase 1 (one proposal per option, assigned), then critique, then the
    synthesis must pick one and name the deciding factor.

State the mode and expected number of voices before starting. A council takes
longer than a single answer; say so once, briefly.

## The three voices

Seat three voices with distinct stances:

- **Advocate** — builds the strongest case for acting, and for the leading
  option.
- **Skeptic** — hunts for wrong assumptions, hidden costs, and failure modes.
- **Analyst** — weighs evidence, base rates, and trade-offs; owns the numbers.

Voices are stances, not personas. Each must argue from evidence and the user's
constraints, not from a character.

### Where voices run

Default: three independent Muse subagents, spawned in parallel.

Optional cross-model seating: if local AI CLIs are already installed and the
user has opted in, seat them instead (for example Codex, Claude Code,
Antigravity). Rules:

- Use only their existing subscription logins. Never ask for, read, or pass
  an API key. Strip API-key and token environment variables from the child
  process environment before calling any CLI.
- Run CLIs read-only / no-tools where the CLI supports it; the council
  deliberates, it does not act.
- If a CLI is missing or not signed in, fall back to a subagent for that seat
  and note the substitution in the report. Never block the council on setup.

## Protocol

### Phase 1 — Independent proposals (blind)

Spawn all three voices in parallel with the same brief: decision, context,
constraints. They must not see each other's answers. Each returns:

- Recommendation in one sentence.
- Reasoning and evidence.
- Key assumptions.
- What would change their mind.

### Phase 2 — Cross-critique (anonymized)

Give each voice the other two proposals labeled only A and B (no stance
names, no model names). Each voice must:

- Name the strongest point in each rival proposal.
- Attack the weakest assumption in each, with specifics.
- Flag any constraint from intake that a proposal violates or ignores.

### Phase 3 — Revision

Each voice revises its own proposal after seeing the critiques. It must state
what it changed and what it refused to change, and why. (Skip in `quick` mode;
go straight to audit.)

### Phase 4 — Audit

Check the revised positions against the intake constraints, line by line.
Report each constraint as satisfied, violated, or unverifiable. An
unverifiable constraint is a finding, not a pass.

### Phase 5 — Synthesis

Write the final report yourself; do not delegate the synthesis. Structure:

```markdown
# Council Report: <decision>

## Recommendation
<one clear recommendation> (Confidence: high/medium/low, disagreement: none/low/high)

## Why
- <the load-bearing reasons, attributed to voices where it matters>

## Conditions
- <what must be true for this recommendation to hold>

## Risks and open questions
- <what the council could not verify>

## Minority report
<the strongest losing argument, quoted or faithfully summarized, with why it lost>

## What would change this conclusion
- <specific evidence or events that would flip the recommendation>
```

In `deep` mode, add a final item-by-item check: list every audit finding and
mark it addressed, partially addressed, or unaddressed in the recommendation.

## Disagreement and early exit

- Score disagreement honestly: `none` (all three converged), `low` (same
  direction, different conditions), `high` (genuinely split).
- If Phase 1 is unanimous and Phase 2 finds no material flaw, stop early,
  say the council converged, and keep the report short.
- If disagreement is `high` after the final round, present the split as the
  result. A clear map of why smart voices disagree is a valid outcome; do
  not manufacture a winner.

## Presets

Domain presets retune the three stances without changing the protocol.
Use one when the decision clearly belongs to a domain; otherwise keep the
default Advocate / Skeptic / Analyst.

- **Security review** — Attacker (how it breaks), Defender (how it holds),
  Auditor (what compliance and evidence require).
- **Pricing** — Growth (what the price unlocks), Margin (unit economics),
  Customer (what the buyer hears and does).
- **Hiring** — Team need (the gap this hire fills), Risk (how this hire
  fails), Market (what else the same budget buys).
- **Architecture** — Velocity (ship speed), Reliability (failure modes at
  scale), Cost (build + run + migrate-away).
- **Research** — Hypothesis (strongest claim), Methods (design flaws),
  Replication (what would make the result believable elsewhere).
- **Creative** — Taste (what is ownable), Audience (who meets it and how),
  Craft (what shipping it actually takes).
- **Family** — Each person (what each affected person cares about),
  Long term (who they are in five years), Reversibility (what can be
  undone, and at what cost to whom).

State the preset in the report header so the reader knows which lenses were
used.

## Confidence rubric

Confidence in the report is earned, not felt:

- **High** — voices converged, load-bearing claims are evidenced, constraints
  audited clean.
- **Medium** — same direction, but a key claim is unverified or a condition
  must hold.
- **Low** — genuine split, or the decision hinges on a forecast nobody can
  evidence. Say what evidence would raise it.

Never report high confidence with high disagreement. That combination means
the synthesis is hiding something.

## Decision journal

After delivering the report, offer to save it as a dated decision record
(decision, recommendation, conditions, disagreement, review date). If the
user accepts:

- Save the full report plus the intake brief, unchanged.
- Set a review date based on the conditions (default: 90 days, or when a
  named trigger event occurs).
- At review, compare outcome against the report: which voice was right,
  which condition broke, whether the minority report aged better. Record the
  verdict in the journal. A council that never checks its own record is just
  theatre.

## Guardrails

- Never invent evidence, prices, dates, or citations. Mark unverified claims
  as unverified in the report.
- Keep the user's private context inside the council. When seating external
  local CLIs, send only the brief the decision needs.
- The council advises; it does not execute. Do not take the recommended
  action unless the user separately asks.
- Preserve the minority report even when the recommendation is confident.
  Especially then.
- Report in the user's language. Keep voice labels (Advocate / Skeptic /
  Analyst) consistent so the user can follow who argued what.
