---
name: research-script-analyzer
description: Research a GitHub org or repo (history and code), build a fact table, and write a script, timeline or deck outline from verified facts only. Use when the user wants a founder script, a repo-based timeline, a deck outline or a talk abstract that must be fact-checked.
---

# Research and script analyzer

## When to use
The user wants a script, timeline, deck outline or abstract about a project, and the facts should come from its GitHub history, code and docs.

## Inputs to confirm (ask once, only if missing)
- Target: `owner` or `owner/repo`.
- Artefact: script, timeline or deck outline; length; audience.
- Voice: first person founder, or company "we".
- Constraints: for example "verified facts only, no metrics".

## Procedure
1. Collect read-only: `gh repo list <owner> --json name,visibility,createdAt,pushedAt,description`, and for a repo `gh pr list --state all`, `gh api repos/<repo>/commits`. Or run `scripts/collect_history.sh` (path is relative to this skill directory).
2. Read the README, LICENSE, release notes, key PR bodies and CI config. Descriptions alone are not evidence.
3. Write a fact table with columns `claim | source | status`. Status values: `verified`, `founder-stated`, `unverified`.
4. Re-check each `verified` row at its source. Check live pages or endpoints before quoting any count. Convert times to the user's time zone.
5. Draft the artefact using only `verified` and `founder-stated` rows. Mark founder-stated facts in speaker notes or a footnote.
6. For decks or videos, produce a one-page storyboard and wait for approval before building.
7. Finish with a short report: founder-stated facts, the agent's own wording, and anything left unverified.

## Rules
- Read-only on source repos. Never change repo visibility.
- Do not invent metrics, customers, team size, stars or third-party backing.
- Do not claim foundation membership or project status beyond what a public source shows.
- Do not post, send, comment or upload. Hand drafts to the owner.
- No secrets or personal contact details in outputs.

## Output
The fact table, the artefact file, and a short report.
