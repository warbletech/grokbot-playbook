#!/usr/bin/env bash
# Read-only collector for Template A. Requires the GitHub CLI (`gh`) logged in.
# Usage:
#   collect_history.sh <owner>            # repo list with dates and descriptions
#   collect_history.sh <owner>/<repo>     # PRs and commits for one repo
set -euo pipefail
target="${1:?usage: collect_history.sh <owner> | <owner>/<repo>}"
limit="${LIMIT:-200}"

if [[ "$target" == */* ]]; then
  echo "## Pull requests (state, merged date, title, url)"
  gh pr list -R "$target" --state all --limit "$limit" \
    --json number,title,state,mergedAt,createdAt,url \
    --jq '.[] | [.number, .state, (.mergedAt // "-" | .[0:10]), .title, .url] | @tsv'
  echo
  echo "## Commits (short sha, date, author, subject)"
  gh api "repos/$target/commits" --paginate \
    --jq '.[] | [.sha[0:7], .commit.author.date[0:10], .commit.author.name, (.commit.message | split("\n")[0])] | @tsv' \
    | head -n "$limit"
else
  echo "## Repositories (created, visibility, name, description)"
  gh repo list "$target" --limit "$limit" \
    --json name,visibility,createdAt,description \
    --jq 'sort_by(.createdAt) | .[] | [(.createdAt[0:10]), .visibility, .name, (.description // "")] | @tsv'
fi
