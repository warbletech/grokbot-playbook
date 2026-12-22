# grokbot-playbook

How Warble Cloud uses Grok Bot to do real work: three case studies from projects we actually ran, plus two reusable templates you can drop into your own Grok Bot.

**Showcase deck:** [How we use Grok Bot at Warble Cloud (9 slides, Google Slides)](https://docs.google.com/presentation/d/1g_M8hy5dh9jjKHyiufL2XoahhHBRTR4R-nTWqCv0Y4I/edit)

## What's in this repo

| Path | What it is |
|---|---|
| [`.grok-plugin/plugin.json`](.grok-plugin/plugin.json) | Grok plugin manifest (`name`, `version`, `description`, `author`, `homepage`, `repository`, `license`, `keywords`) |
| [`skills/research-script-analyzer/`](skills/research-script-analyzer/) | Marketplace skill: research and script analyzer, with `SKILL.md` and `scripts/` |
| [`skills/youtube-shorts-elevenlabs/`](skills/youtube-shorts-elevenlabs/) | Marketplace skill: script-driven YouTube Shorts with ElevenLabs, with `SKILL.md` and `scripts/` |
| [`docs/case-studies/`](docs/case-studies/) | Three case studies (below) |
| [`templates/research-script-analyzer/`](templates/research-script-analyzer/) | **Template A**: research and script analyzer for repo-based, code-driven development |
| [`templates/youtube-shorts-elevenlabs/`](templates/youtube-shorts-elevenlabs/) | **Template B**: script-driven YouTube Shorts with ElevenLabs |
| [`media/`](media/) | The journey carousel PDF and a contact sheet |

## Grok Marketplace plugin

This repo is packaged as a Grok plugin so `xai-org/plugin-marketplace` can index it from a remote URL pinned to a commit SHA.

| Component | Path |
|---|---|
| Manifest | [`.grok-plugin/plugin.json`](.grok-plugin/plugin.json) |
| Skill: research and script analyzer | [`skills/research-script-analyzer/SKILL.md`](skills/research-script-analyzer/SKILL.md) |
| Skill: YouTube Shorts with ElevenLabs | [`skills/youtube-shorts-elevenlabs/SKILL.md`](skills/youtube-shorts-elevenlabs/SKILL.md) |

The marketplace generator `scripts/generate-plugin-index.py` discovers both skills from the conventional `skills/` directory. The original `templates/` folders stay in place, with `prompt.md`, `examples/`, and `README.md`, so existing links in this README and in the case studies keep working.

## Case studies

| # | Case study | One line |
|---|---|---|
| 1 | [warbleoss.org: keeping the site in step with the repos](docs/case-studies/01-warbleoss-reconciliation.md) | Link and org consolidation, renames, claim fixes, and a video caption caught disagreeing with the live server. |
| 2 | [Promotion on YouTube and LinkedIn with the ElevenLabs plugin](docs/case-studies/02-youtube-linkedin-elevenlabs.md) | Narrated videos on our TechVox channel and LinkedIn posts, each published only after the founder's approval. |
| 3 | [The Warble Cloud journey kit](docs/case-studies/03-journey-kit.md) | A founder script, a slow carousel video and an 11-slide deck, built from verified facts only. |

## The two templates

| Template | What it does | Start here |
|---|---|---|
| **A. Research and script analyzer** | Reads a GitHub org or repo (history and code), checks each fact against a source, and writes a script, timeline or deck outline from verified facts only. | [`templates/research-script-analyzer/README.md`](templates/research-script-analyzer/README.md) |
| **B. Script-driven YouTube Shorts with ElevenLabs** | Takes an approved script, adds an ElevenLabs voiceover (plus optional music and sound), builds a 9:16 Short with captions, checks length and captions, and hands off for upload or scheduling after human approval. | [`templates/youtube-shorts-elevenlabs/README.md`](templates/youtube-shorts-elevenlabs/README.md) |

The two work well together: Template A produces a verified script, and Template B turns that script into a Short.

## How to reuse a template

1. Open the template folder and read its `README.md` for the step-by-step flow.
2. Copy `SKILL.md` into your Grok Bot as a skill, or paste the prompt from `prompt.md` into a chat.
3. Fill in the inputs shown in `examples/inputs/`, then compare your results with `examples/outputs/`.
4. Keep the human approval steps: nothing is published, posted or uploaded until the owner approves it.

## Verification policy

- **Verified facts only.** Every claim here maps to a repo, PR, commit, page, or the founder's own words. Where a fact came only from the founder, we say so.
- **No invented metrics.** If a number has no source, we leave it out. This repo claims no views, impressions or engagement figures.
- **Dates are as recorded.** Repository dates are the creation dates GitHub reports; repos transferred into `warbletech` keep their earlier dates.
- **Drafts are labelled.** Where a video or PR was still a draft at the time we recorded it, we say so.
- **Human approval.** Public posting, uploads, repo visibility changes and spending need explicit owner approval.
- **No secrets.** No tokens or personal contact details appear in any file.

## License

Apache-2.0. See [LICENSE](LICENSE).
