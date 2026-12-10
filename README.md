# grokbot-playbook

How Warble Cloud uses Grok Bot (the AI assistant app) to do real work in the open: three case studies drawn from what we actually did, plus two reusable templates you can paste into your own Grok Bot.

> **Status: private draft for a Grok Bot demo registration.** Facts here come from our GitHub history and from our agents' own work logs. Anything we could not verify is marked `TODO(Avinash)`; we do not publish numbers we cannot source.

## What's in this repo

| Path | What it is |
|---|---|
| [`docs/case-studies/`](docs/case-studies/) | Three case studies (below) |
| [`templates/research-script-analyzer/`](templates/research-script-analyzer/) | **Template A**: research and script analyzer for repo-based, code-driven development |
| [`templates/youtube-shorts-elevenlabs/`](templates/youtube-shorts-elevenlabs/) | **Template B**: script-driven YouTube Shorts with ElevenLabs |
| [`media/`](media/) | Contact sheets and the journey carousel PDF |
| [`docs/open-todos.md`](docs/open-todos.md) | Everything we could not verify, for the founder to confirm |

## Case-study index

| # | Case study | One line |
|---|---|---|
| 1 | [warbleoss.org: keeping the site, the repos and the claims in agreement](docs/case-studies/01-warbleoss-reconciliation.md) | Link and org consolidation, renames, claim fixes, and a video caption caught disagreeing with the live server. |
| 2 | [Promotion on YouTube and LinkedIn with the ElevenLabs plugin](docs/case-studies/02-youtube-linkedin-elevenlabs.md) | Narrated videos on our TechVox channel and LinkedIn posts, each gated on the founder's approval. |
| 3 | [The Warble Cloud journey kit](docs/case-studies/03-journey-kit.md) | A founder script, a slow carousel video and an 11-slide deck, built from verified facts only. |

## The two templates

| Template | What it does | Start here |
|---|---|---|
| **A. Research and script analyzer** | Reads a GitHub org or repo (history and code), researches it, checks each fact against a source, and writes a script, timeline or deck outline from verified facts only. | [`templates/research-script-analyzer/README.md`](templates/research-script-analyzer/README.md) |
| **B. Script-driven YouTube Shorts with ElevenLabs** | Takes an approved script to an ElevenLabs voiceover (plus optional music and sound), builds a 9:16 Short with captions, runs length and caption checks, then hands off for upload or scheduling after human approval. | [`templates/youtube-shorts-elevenlabs/README.md`](templates/youtube-shorts-elevenlabs/README.md) |

The two chain naturally: Template A produces a verified script; Template B turns that script into a Short.

## How to reuse a template

1. Open the template folder and read its `README.md` (the step-by-step flow).
2. Copy `SKILL.md` into your Grok Bot as a skill, or paste the prompt from `prompt.md` into a chat.
3. Fill in the inputs shown in `examples/inputs/`; compare your results with `examples/outputs/`.
4. Keep the human gates: nothing is published, posted or uploaded until the owner approves it in their own words.

## Ground rules we follow (and the templates encode)

- Verified facts only. Every claim in a script maps to a repo, PR, commit, page or the founder's own words.
- No invented metrics. If a number has no source, leave it out.
- Public posting, uploads, repo visibility changes and spending need explicit owner approval.
- No secrets, tokens or personal contact details in any file.

## License

Apache-2.0. See [LICENSE](LICENSE).
