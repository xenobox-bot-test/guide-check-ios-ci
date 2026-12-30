#!/bin/bash
set -euo pipefail
repo=${1:?Usage: missing-runs.sh OWNER/REPO WORKFLOW_FILE [BRANCH]}
workflow=${2:?Usage: missing-runs.sh OWNER/REPO WORKFLOW_FILE [BRANCH]}
branch=${3:-main}

pushes=$(gh api --paginate "repos/$repo/activity?ref=refs/heads/$branch&time_period=week&per_page=100" --jq '
  .[] | select(.activity_type != "branch_deletion")
  | (.timestamp | fromdateiso8601) as $at
  | select($at > now - 2 * 86400 and $at < now - 15 * 60)
  | "\(.after) \(.timestamp)"')

missing=0
while read -r sha time; do
  [ -n "$sha" ] || continue
  runs=$(gh api "repos/$repo/actions/workflows/$workflow/runs?head_sha=$sha&per_page=100" --jq '
    [.workflow_runs[] | select(.event == "push" or .event == "workflow_dispatch")] | length')
  [ "$runs" -eq 0 ] || continue
  if ! answer=$(gh api "repos/$repo/contents/.github/workflows/$workflow?ref=$sha" --silent 2>&1); then
    case $answer in
      *"HTTP 404"*) continue ;;
      *) echo "$answer" >&2; exit 2 ;;
    esac
  fi
  echo "No run of $workflow for $sha, pushed $time"
  missing=$((missing + 1))
done <<< "$pushes"
echo "Commits without a run: $missing"
[ "$missing" -eq 0 ]
