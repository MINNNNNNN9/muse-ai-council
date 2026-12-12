# AI Council — a Muse skill

![AI Council](assets/banner.svg)

[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE) ![No API keys](https://img.shields.io/badge/API%20keys-none-blue.svg) ![Muse skill](https://img.shields.io/badge/Muse-skill-purple.svg) ![Bilingual docs](https://img.shields.io/badge/docs-EN%20%2F%20%E7%B9%81%E4%B8%AD-orange.svg)

**Don't trust one AI. Make three argue first.**

AI Council is a skill for [Muse](https://muse.ai) that turns a hard
decision into a structured three-way deliberation. Three independent voices
propose, critique each other, revise, and audit — then you get one report that
shows the conclusion, the disagreement, and the minority view that survived.

One model gives you an answer. A council gives you the argument behind it.

[繁體中文說明](README.zh-TW.md)

## Why

A single AI answer hides its own uncertainty. It sounds confident whether it
is right or guessing, and you never see the strongest counter-argument.

AI Council fixes that with process, not prompts:

1. **Independent proposals** — three voices answer blind, without seeing each
   other, so they can't anchor on the first idea.
2. **Cross-critique** — each voice attacks the other two proposals:
   wrong assumptions, missing evidence, hidden costs.
3. **Revision** — each voice revises its own position after the critique.
4. **Audit** — the revised positions are checked against your constraints.
5. **Synthesis** — one final report: recommendation, conditions, risks,
   disagreement level, and the minority report, preserved verbatim.

If all three agree quickly, the council stops early and tells you so.
If they don't, you see exactly where and why they split.

## Install

Ask your Muse:

> Install the ai_council skill from https://github.com/MINNNNNNN9/muse-ai-council

Or manually copy `skill/ai_council/` into your Muse custom skills folder:

```sh
git clone https://github.com/MINNNNNNN9/muse-ai-council
cd muse-ai-council && sh install.sh
```

## Use

Just ask for a council on any decision that matters:

- "Convene the council: should we migrate our backend to Go this quarter?"
- "讓三個 AI 吵一下：要不要把客服全面改成 AI？"
- "Council mode, quick: Postgres or SQLite for a single-user desktop app?"
- "Deep council on this contract — find what we'd regret signing."

Modes (see [examples](examples/README.md) for each):

| Mode | Rounds | Best for |
| --- | --- | --- |
| [`quick`](examples/quick-mode.md) | 1 critique round | Everyday choices, sanity checks |
| `standard` (default) | critique + revision + audit | Decisions with real cost |
| `deep` | 2–3 rounds + final item-by-item check | Irreversible or expensive decisions |
| [`premortem`](examples/premortem.md) | failure stories, worked backward | Plans you're about to approve |
| [`redteam`](examples/redteam.md) | all voices attack a made decision | Decisions you want stress-tested |
| [`tiebreak`](examples/tiebreak.md) | two options, forced pick | Deadlocks |

After the report, the council offers to save it as a **decision journal**
entry with a review date — so in 90 days you can check which voice was right
and whether the minority report aged better.

## No API keys. Ever.

AI Council runs entirely inside Muse using its own subagents — no API keys,
no extra accounts, no per-token billing surprises.

If you already have local AI CLIs installed and signed in with your own
subscriptions (for example Codex, Claude Code, or Antigravity), the skill can
optionally seat them at the table for true cross-model deliberation. It uses
only their existing subscription logins, strips API-key environment variables
before calling them, and never asks you to paste a key anywhere.

## What the report looks like

```markdown
# Council Report: Postgres or SQLite for a single-user desktop app?

## Recommendation
SQLite, with a written migration trigger. (Confidence: high, disagreement: low)

## Why
- All three voices agreed the workload is single-writer and local-first.
- The Skeptic's backup concern is answered by WAL mode + file copy.

## Conditions
- Revisit if multi-device sync enters the roadmap.

## Minority report
The Analyst argued Postgres now avoids a painful migration later; the council
judged that cost speculative against a certain ops burden today.

## What would change this conclusion
A second concurrent writer, or a sync requirement within 12 months.
```

Full sample sessions for every mode and preset are in [examples/](examples/README.md).

## Design principles

- **Blind first round.** Independence before influence.
- **Disagreement is data.** The report measures it instead of smoothing it over.
- **Minority views survive.** The losing argument is quoted, not deleted.
- **Constraints are audited.** Your budget, deadline, and non-negotiables are
  checked line by line, not vibes.
- **Early exit.** Unanimous and uncontested means short. Your time matters.

## How it compares

| | Single prompt | "Debate" prompts | AI Council |
| --- | --- | --- | --- |
| Independent first answers | — | rarely | blind by protocol |
| Critique quality | — | persona theatre | anonymized, steelman-first |
| Your constraints checked | if you remind it | if you remind it | audited line by line |
| Disagreement visible | hidden | performed | measured and reported |
| Minority view kept | — | — | preserved verbatim |
| Track record | — | — | decision journal + review |

## Docs

- [The protocol, in depth](docs/protocol.md) — why each phase exists
- [Decision brief templates](docs/decision-templates.md) — product, hiring,
  pricing, contracts, personal, creative, family, pre-mortem
- [Privacy and safety](docs/privacy-and-safety.md) — what data goes where
- [Eval scenarios](eval/scenarios.md) — how to test council quality
  ([繁中版](eval/scenarios.zh-TW.md))
- [Slide outline](docs/slide-outline.md) · [One-page brief](docs/one-page-brief.md) — presenting the report
- [Presets](docs/presets.md) — security, pricing, hiring, architecture, research, creative, family lenses
- [When not to convene](docs/when-not-to-use.md) · [Anti-patterns](docs/anti-patterns.md) · [Glossary](docs/glossary.md) · [FAQ](docs/faq.md)
- [Roadmap](ROADMAP.md) · [Changelog](CHANGELOG.md) ·
  [Contributing](CONTRIBUTING.md)

## FAQ

**Is this just three prompts in a trench coat?**
The prompts are the easy part. The skill is the protocol: blind proposals,
anonymized critique, revision, constraint audit, disagreement scoring, and a
report format that refuses to fake consensus.

**Does it work for non-technical decisions?**
Yes — hiring, pricing, moving cities, signing a lease. If it has trade-offs
and a cost of being wrong, it belongs in the council.

**What does it cost?**
Whatever your Muse plan already covers. Optional local CLIs use your existing
subscriptions. No API keys are read, stored, or sent anywhere.

## Star it if it saved you from a confident wrong answer

If the council ever talks you out of a decision you would have regretted —
or talks you into one with your eyes open — a star helps the next person
find it. Issues with anonymized bad reports help even more.

## License

MIT
