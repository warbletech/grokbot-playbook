# Template A: Research and script analyzer (repo-based, code-driven)

Turn a GitHub org or repo into a **script, timeline or deck outline** in which every claim traces to a source.

**Use it when:** you need a founder script, a "how we got here" timeline, a pitch-deck outline or a talk abstract, and you want the claims to hold up if someone checks them.

**What you get:** a fact table (claim, source, status), then the artefact built only from table rows marked `verified` or `founder-stated`.

## Contents

| File | Purpose |
|---|---|
| [`SKILL.md`](SKILL.md) | Drop-in Grok Bot skill |
| [`prompt.md`](prompt.md) | The same flow as a paste-in chat prompt |
| [`scripts/collect_history.sh`](scripts/collect_history.sh) | Read-only `gh` collector: repos, dates, PRs, commits |
| [`examples/inputs/`](examples/inputs/) | Example brief and fact table |
| [`examples/outputs/`](examples/outputs/) | Real outputs: a founder script and a verified timeline |

## The flow

1. **Brief.** Say the artefact (script, timeline, deck outline), audience, length, voice (for example "company we"), and any constraints (verified facts only, no metrics).
2. **Collect (read-only).** Run `scripts/collect_history.sh <org-or-owner/repo>`. It lists repos with creation dates and descriptions, and, for one repo, PRs and commits. It never writes, comments or changes visibility.
3. **Read the code and docs that back the story.** READMEs, release notes, PR bodies, `LICENSE`, CI. Do not rely on descriptions alone.
4. **Build the fact table.** One row per claim: `claim | source URL or file | status`. Status is `verified` (a source shows it), `founder-stated` (only the owner said it; mark it as such) or `unverified` (leave out, or list it for the owner to confirm).
5. **Fact-check pass.** Re-open each `verified` source. Check live endpoints (a page or `/health`) before quoting a count. Check dates against the source's own timestamps and convert to the owner's time zone.
6. **Write the artefact** from table rows only. Public posting, naming and licence claims stay conservative (for example, never call a project a foundation project before acceptance).
7. **Storyboard or outline for approval.** For decks and videos, show a one-page plan first and build only after the owner approves.
8. **Deliver with a short report:** what is founder-stated, what is the agent's own wording, and what stayed unverified.

## Guardrails

- Read-only on source repos. Never make a private repo public.
- No metrics without a source. No customer, team-size or backing claims unless the repo or the owner provides them.
- Nothing is posted, sent or published by this template.
- Do not copy secrets, tokens or personal contact details into outputs.

## Real runs of this template

- [Case study 1](../../docs/case-studies/01-warbleoss-reconciliation.md): claims on the site checked against repos and live servers.
- [Case study 3](../../docs/case-studies/03-journey-kit.md): the founder script and deck.
