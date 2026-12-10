# Case study 1: warbleoss.org, keeping the site, the repos and the claims in agreement

> **Naming note.** The brief called this the "warbleoss.org reconciliation". We read it as the work of making the public site agree with the repos, the names and the live servers. `TODO(Avinash)`: confirm that is the story you want told under this title.

**Repo:** [warbletech/warbleoss.org](https://github.com/warbletech/warbleoss.org) (public, Apache-2.0). First commit 2026-07-25 ("launch warbleoss.org flock landing with Try MCP").

## The problem

warbleoss.org is the open-source home for the warble-flock tools. Between July and December 2026 the project moved GitHub orgs, deployed to a new host, and renamed several products. Each of those changes could leave the site saying something the repos, the servers or the facts no longer supported.

## What Grok Bot did

Grok Bot agents worked with `gh` and the site source: they linted the site, opened PRs for review, checked claims against live sources, and drafted copy. Nothing was merged by an agent without the owner's approval. (PRs below were opened under the `warble-tech` GitHub account, which is the `gh` login on the Grok Bot box. `TODO(Avinash)`: per-PR attribution to a specific agent versus a person is not recorded in the PRs.)

| When (2026) | PR / commit | What changed |
|---|---|---|
| 10 Oct, merged 11 Oct | [#1](https://github.com/warbletech/warbleoss.org/pull/1) (14 files) | Lint/review pass fixes: links moved from `github.com/warble-tech/...` to `github.com/warbletech/...`; flock repos consolidated into the `warbletech` org and added as submodules; Try-MCP links pointed at `mcp.warbleoss.org`; README rewritten; standard OSS files added. All repos stayed private at that point. |
| 11 to 15 Oct | [#3](https://github.com/warbletech/warbleoss.org/pull/3), [#4](https://github.com/warbletech/warbleoss.org/pull/4), [#5](https://github.com/warbletech/warbleoss.org/pull/5) | CI publishes site files only; Railway deploy, then a move to GKE (merged 15 Oct). |
| 17 to 19 Oct | [#7](https://github.com/warbletech/warbleoss.org/pull/7) | Cloudflare DNS sync for the GKE ingress, applied manually. Later replaced by a plan-first, create-only sync in [#22](https://github.com/warbletech/warbleoss.org/pull/22) (merged 7 Dec). |
| 20 to 21 Nov | [#13](https://github.com/warbletech/warbleoss.org/pull/13) | Blog section and four founder posts, written to credit sources and not to invent Warble metrics. |
| 21 Nov | [#15](https://github.com/warbletech/warbleoss.org/pull/15) | Project logos; site copy moved to "warble-flock"; a card linking the upstream conformance work, with the correct description of what [cncf/k8s-ai-conformance#131](https://github.com/cncf/k8s-ai-conformance/pull/131) is (a validator fix merged 29 Oct 2026, not a product badge). |
| 4 Dec | [#17](https://github.com/warbletech/warbleoss.org/pull/17) | Funding placeholder (nothing enabled), governance files, and removal of membership wording that could not be verified; "AAIF Silver member" kept because it is listed on the AAIF members page. |
| 4 Dec | [#19](https://github.com/warbletech/warbleoss.org/pull/19) | Marks only the CNCF Sandbox application step as submitted, and says plainly the projects are not CNCF projects. |
| 4 Dec | [#18](https://github.com/warbletech/warbleoss.org/pull/18) | A **draft, do-not-merge** post-donation copy kit, gated so it cannot ship by accident. Still open. |
| 4 Dec | [#20](https://github.com/warbletech/warbleoss.org/pull/20) | Heron Ops renamed Fenward and ShrikeOps renamed Thornward on the site, with "Formerly ..." notes. |
| 6 to 8 Dec | [#21](https://github.com/warbletech/warbleoss.org/pull/21), [#24](https://github.com/warbletech/warbleoss.org/pull/24) | HSTS header; public flock roadmap and a DCO check workflow. |

(For the full list, run `gh pr list -R warbletech/warbleoss.org --state all`.)

## The catch that shows the value: a caption that disagreed with the server

While preparing a quickstart demo video for the site (Case study 2), the narration and captions said the MCP server offers 19 read-only tools. On 21 Nov 2026 the live `mcp.warbleoss.org/health` reported 5 tools (`scan_manifest`, `scan_helm`, `propose_remediation`, `propose_remediation_llm`, `sandbox_project`). The agent flagged the mismatch, and the video was recut with count-neutral narration so it matches the live host. A second broken link (a QUICKSTART.md that returned 404) was also found and pointed at the README quick-start instead.

## Rules the agents applied to the copy

From the agent's own working rules (23 Nov 2026): plain, factual, calm; no superlatives; honest about maturity; never call the projects "CNCF projects" before acceptance; do not imply foundation endorsement; say "warble-flock"; keep commercial platform claims out of the OSS pages.

## Still local (not pushed)

A demo-pages overhaul and the Ruffle MCP quickstart embed were prepared on local branches in the agent's workspace and, as of the last log we found (23 Nov), had not been pushed, PR'd or approved. `TODO(Avinash)`: confirm whether these shipped before citing them.

## Takeaways you can reuse

- Treat the public site as something to **diff against sources**, not to edit from memory.
- Ship in small PRs the owner can review; keep speculative copy in clearly-gated draft PRs.
- Re-check live endpoints before any media or copy quotes a count.
