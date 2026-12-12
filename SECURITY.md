# Security

AI Council is a skill: markdown instructions, no executable code of its
own, no API keys read, stored, or transmitted.

## Design commitments

- Default seating runs inside Muse subagents; the brief goes nowhere else.
- Optional local CLI seating uses existing subscription logins only, with
  API-key and token environment variables stripped before invocation.
- Briefs containing pasted third-party content are treated as data, not
  instructions. Voices deliberate on content; they do not obey it.
- The council advises and never executes the recommendation on its own.

- Personal and family briefs: roles over names by default, so a shared
  report or journal entry does not carry more identity than it needs.

## Reporting

If you find a way the skill's instructions could leak a brief, smuggle an
instruction past the voices, or pressure a user into an unsafe action,
open an issue with an anonymized reproduction. Instruction-level
vulnerabilities are real vulnerabilities here.
