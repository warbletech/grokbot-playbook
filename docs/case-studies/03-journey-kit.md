# Case study 3: the Warble Cloud journey kit

**Brief (from the founder):** tell the Warble Cloud story, "not a launch story but a reformation movement", as a LinkedIn post, a script in his own voice, a slow carousel video and a pitch deck, using only what GitHub and the site can back up.

## What Grok Bot built

| Piece | What it is | Where |
|---|---|---|
| LinkedIn post (draft) | Written from the founder's own reflection, in company "we" voice. **Not posted.** | n/a |
| Founder script | About two minutes, written in his voice from the `warble-tech` / `warbletech` GitHub history. | [`templates/research-script-analyzer/examples/outputs/founder-script.md`](../../templates/research-script-analyzer/examples/outputs/founder-script.md) |
| Slow carousel video | 1080x1350, about 51 seconds, eleven slides cross-faded with `ffmpeg` (zoompan plus xfade); also exported as a PDF carousel. | [`media/warblecloud-journey-carousel.pdf`](../../media/warblecloud-journey-carousel.pdf). The MP4 is about 8 MB and is not stored in the repo. |
| Pitch deck | 11 slides in Google Slides, with the founder's photos, the Warble logo, and a closing advisory call to action. | [Google Slides](https://docs.google.com/presentation/d/1UGYWtu0wRR7mkFN35z20iL4Uu_T3nzIpl58mMAlQzSY/edit) |

## How the facts were handled

1. **Collect.** The agent pulled the orgs' repository lists with creation dates and descriptions (`gh repo list`), and the text of the company site repo.
2. **Narrow to verified facts.** Midway, the founder asked for the deck to be built from verified facts only: the site's positioning plus the GitHub timeline, with no unproven metrics. The agent dropped earlier history it could not source, team-size and customer claims, star counts, third-party backing claims and every percentage.
3. **Cite the sources.** Each slide's speaker notes list where its content came from.
4. **Flag founder-only facts.** The agent told the founder which facts came only from him, such as the 1 Oct 2026 org-creation date, the status of warble-flock and his conference-talk details. The late-October merge of our conformance PR is confirmed by [cncf/k8s-ai-conformance#131](https://github.com/cncf/k8s-ai-conformance/pull/131) (merged 29 Oct 2026).
5. **Storyboard before build.** The agent produced a one-page overview of the planned slides and waited for approval before filling them in.

## The timeline the story used (from repository creation dates)

- **Apr 2026:** first repositories, including warble-core and the public Thornward (formerly ShrikeOps), Fenward (formerly Heron Ops) and Starling.
- **Jul 2026:** warble-army (now warble-flock), warble-linux and warbleoss.org, all created 25 Jul.
- **Aug 2026:** k8s-ai-conformance fork created 4 Aug.
- **Oct 2026:** warbletech org; FRAKMA community edition repo `warble-oss` created 28 Oct; conformance PR #131 merged 29 Oct.
- **Dec 2026:** `frakma-ce` (Apache-2.0) created 4 Dec.

Repository creation dates are what GitHub reports; repositories transferred into `warbletech` keep earlier dates.

## Note on the FRAKMA community edition

The founder script says the FRAKMA community edition was published under Apache-2.0 in December. `warbletech/frakma-ce` carries an Apache-2.0 licence file, but on 11 Dec 2026 both `warbletech/frakma-ce` and `warbletech/warble-oss` were private. Check their current visibility before reusing the word "published". We did not change any repository's visibility.

## Lessons

- The "verified facts only" rule turned a marketing-heavy first plan into one the founder could defend line by line.
- The lockdown origin is told in the founder's voice in the deck; the website credits the idea to "the founding team".
- A few short lines on the founder, why-open-cloud and values slides are the agent's wording, not quotes.

## Reuse

These steps are packaged as [Template A](../../templates/research-script-analyzer/README.md).
