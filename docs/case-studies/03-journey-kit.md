# Case study 3: the Warble Cloud journey kit

**Brief (founder, in a group chat with his agents):** tell the Warble Cloud story, "not a launch story but a reformation movement", as a LinkedIn post, a script in his own voice, a slow carousel video and a pitch deck, using only what GitHub and the site can back up.

## What Grok Bot built

| Piece | What it is | Where |
|---|---|---|
| LinkedIn post (draft) | Written from the founder's own reflection, in company "we" voice. **Not posted.** | n/a |
| Founder script | About two minutes, written in his voice from the `warble-tech` / `warbletech` GitHub history. | [`templates/research-script-analyzer/examples/outputs/founder-script.md`](../../templates/research-script-analyzer/examples/outputs/founder-script.md) |
| Slow carousel video | 1080x1350, about 51 seconds, eleven slides cross-faded with `ffmpeg` (zoompan plus xfade); also exported as a PDF carousel. | PDF: [`media/warblecloud-journey-carousel.pdf`](../../media/warblecloud-journey-carousel.pdf); contact sheet: [`media/journey-carousel-contact-sheet.jpg`](../../media/journey-carousel-contact-sheet.jpg). The MP4 is about 8 MB and is kept out of the repo. |
| Pitch deck | 11 slides in Google Slides, the founder's photos, the Warble logo, a funding slide with figures he supplied, and a closing call to action. | [Google Slides](https://docs.google.com/presentation/d/1UGYWtu0wRR7mkFN35z20iL4Uu_T3nzIpl58mMAlQzSY/edit) (not shared publicly; set sharing yourself). Contact sheet: [`media/journey-deck-contact-sheet.jpg`](../../media/journey-deck-contact-sheet.jpg) |

## How the facts were handled

1. **Collect.** The agent pulled the org's repository list with creation dates and descriptions (`gh repo list`), and the text of the company site repo.
2. **Constrain.** Midway, the founder tightened the brief: build the deck from verified facts only, meaning the site's positioning plus the GitHub timeline, with no unproven metrics. The agent dropped earlier history it could not source, the team-size and customer claims, star counts, third-party backing claims and every percentage.
3. **Mark the sources.** Each slide's speaker notes list where its content came from.
4. **Flag what is not in the repos.** The agent told the founder which facts came only from him: the 1 Oct 2026 org-creation date, the late-October merge of our conformance PR ([cncf/k8s-ai-conformance#131](https://github.com/cncf/k8s-ai-conformance/pull/131), merged 29 Oct 2026), the status of warble-flock, his conference-talk details, and the funding figures.
5. **Storyboard before build.** The agent produced a one-page contact sheet of the planned slides and waited for approval before filling them in.

## The verified timeline the story used (from repository creation dates)

- **Apr 2026:** first repositories, including warble-core (private) and the public Thornward (formerly ShrikeOps) and Fenward (formerly Heron Ops); Starling.
- **Jul 2026:** warble-army (now warble-flock), warble-linux and warbleoss.org, all created 25 Jul.
- **Aug 2026:** k8s-ai-conformance fork created 4 Aug.
- **Oct 2026:** warbletech org; FRAKMA community edition repo `warble-oss` created 28 Oct; conformance PR #131 merged 29 Oct.
- **Dec 2026:** `frakma-ce` (Apache-2.0) created 4 Dec.

Repository creation dates are what GitHub reports; repositories transferred into `warbletech` keep earlier dates.

## Check before reuse: FRAKMA community edition visibility

The December step of the story says the FRAKMA community edition was published under Apache-2.0. When we re-checked on 11 Dec 2026, `warbletech/frakma-ce` (created 4 Dec 2026) and `warbletech/warble-oss` were both reported as **private** with an Apache-2.0 licence file, although an earlier history snapshot (9 Dec) listed `frakma-ce` as public. `TODO(Avinash)`: confirm the intended visibility before the script, deck or carousel says "published" or "open for anyone". We did not change any repository's visibility.

## What went right, and what we would flag

- Right: the "verified facts only" rule turned a marketing-heavy first plan into one the founder could defend line by line.
- Flag: the lockdown origin slide is told in the founder's voice; the website attributes the idea to "the founding team". `TODO(Avinash)`: pick one.
- Flag: a few short lines on the founder, why-open-cloud and values slides are the agent's wording, not quotes.

## Reuse

The collect, constrain, source-mark and storyboard steps are packaged as [Template A](../../templates/research-script-analyzer/README.md).
