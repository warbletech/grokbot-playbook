# Case study 1: warbleoss.org, keeping the site in step with the repos

By "reconciliation" we mean the work of keeping the public site in agreement with the repos, the product names and the live servers.

**Repo:** [warbletech/warbleoss.org](https://github.com/warbletech/warbleoss.org) (public, Apache-2.0). First commit 2026-07-25 ("launch warbleoss.org flock landing with Try MCP").

## The problem

warbleoss.org is the open-source home for the warble-flock tools. Between July and December 2026 the project moved GitHub orgs, deployed to a new host, and renamed several products. Each change could leave the site saying something the repos, the servers or the facts no longer supported.

## What Grok Bot did

Grok Bot worked with `gh` and the site source: it linted the site, opened PRs for review, checked claims against live sources, and drafted copy. No agent merged anything without the owner's approval. The PRs below were opened under the `warble-tech` GitHub account.

| When (2026) | PR | What changed |
|---|---|---|
| 10 Oct, merged 11 Oct | [#1](https://github.com/warbletech/warbleoss.org/pull/1) (14 files) | Review fixes: links moved from `github.com/warble-tech/...` to `github.com/warbletech/...`; flock repos consolidated into the `warbletech` org and added as submodules; Try-MCP links pointed at `mcp.warbleoss.org`; README rewritten; standard open-source files added. All repos stayed private at that point. |
| 11 to 15 Oct | [#3](https://github.com/warbletech/warbleoss.org/pull/3), [#4](https://github.com/warbletech/warbleoss.org/pull/4), [#5](https://github.com/warbletech/warbleoss.org/pull/5) | CI publishes site files only; Railway deploy, then a move to GKE (merged 15 Oct). |
| 17 to 19 Oct | [#7](https://github.com/warbletech/warbleoss.org/pull/7) | Cloudflare DNS sync for the GKE ingress, applied manually. Later replaced by a plan-first, create-only sync in [#22](https://github.com/warbletech/warbleoss.org/pull/22) (merged 7 Dec). |
| 20 to 21 Nov | [#13](https://github.com/warbletech/warbleoss.org/pull/13) | Blog section and four founder posts, written with credited sources and no invented Warble metrics. |
| 21 Nov | [#15](https://github.com/warbletech/warbleoss.org/pull/15) | Project logos; site copy moved to "warble-flock"; a card linking the upstream conformance work, with an accurate description of [cncf/k8s-ai-conformance#131](https://github.com/cncf/k8s-ai-conformance/pull/131) (a validator fix merged 29 Oct 2026, not a product badge). |
| 4 Dec | [#17](https://github.com/warbletech/warbleoss.org/pull/17) | Funding placeholder (nothing enabled), governance files, and removal of membership wording that could not be verified; "AAIF Silver member" kept because it is listed on the AAIF members page. |
| 4 Dec | [#19](https://github.com/warbletech/warbleoss.org/pull/19) | Marks only the CNCF Sandbox application step as submitted, and says plainly that the projects are not CNCF projects. |
| 4 Dec | [#18](https://github.com/warbletech/warbleoss.org/pull/18) | A **draft, do-not-merge** post-donation copy kit, clearly marked so it cannot ship by accident. Still open. |
| 4 Dec | [#20](https://github.com/warbletech/warbleoss.org/pull/20) | Heron Ops renamed Fenward and ShrikeOps renamed Thornward on the site, with "Formerly ..." notes. |
| 6 to 8 Dec | [#21](https://github.com/warbletech/warbleoss.org/pull/21), [#24](https://github.com/warbletech/warbleoss.org/pull/24) | HSTS header; public flock roadmap and a DCO check workflow. |

For the full list, run `gh pr list -R warbletech/warbleoss.org --state all`.

## The catch: a caption that disagreed with the server

While preparing a quickstart demo video for the site (see [Case study 2](02-youtube-linkedin-elevenlabs.md)), the narration and captions said the MCP server offers 19 read-only tools. On 21 Nov 2026 the live `mcp.warbleoss.org/health` reported 5 tools (`scan_manifest`, `scan_helm`, `propose_remediation`, `propose_remediation_llm`, `sandbox_project`). The agent flagged the mismatch, and the video was recut with narration that states no tool count, so it matches the live host. A broken link (a QUICKSTART.md that returned 404) was also found and pointed at the README quick start instead.

## Rules applied to the copy

Plain, factual and calm; no superlatives; honest about maturity; never call the projects "CNCF projects" before acceptance; do not imply foundation endorsement; say "warble-flock"; keep commercial platform claims out of the open-source pages.

## Takeaways

- Check the public site against its sources instead of editing it from memory.
- Ship in small PRs the owner can review, and keep speculative copy in clearly marked draft PRs.
- Re-check live endpoints before any video or copy quotes a count.
