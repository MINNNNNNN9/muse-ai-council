# Contributing

Thanks for helping the council get smarter.

## Good contributions

- **New eval scenarios** (`eval/scenarios.md`), especially ones where the
  council currently fails: fake consensus, missed constraints, invented
  evidence, confidence that doesn't match disagreement.
- **Decision templates** for domains not covered yet.
- **Protocol improvements** with a failure story attached: what went wrong,
  which phase should have caught it, what change catches it.
- **Translations** into new languages (docs are EN + Traditional Chinese
  today). Keep the tagline's punch; keep trap names recognizable across
  languages.

## Ground rules

- The skill must never require an API key. Subscription logins and in-Muse
  subagents only.
- Protocol changes must preserve: blind first round, anonymized critique,
  constraint audit, minority report, honest confidence.
- Examples must be fictional or fully anonymized. No real user data, ever.
- Keep SKILL.md tight. It is loaded into context; every line must earn its
  place. Depth belongs in `docs/`.

## Reporting a bad council

Open an issue with: the brief (anonymized), the mode, the report, and which
check in `eval/scenarios.md` it failed. A reproducible bad report is worth
more than a feature request.
