#!/usr/bin/env bash
# Cut a release: bump version via the "Prepare Release" workflow, which tags
# vX.Y.Z and triggers the CI release build.
#
# Usage: scripts/release.sh [patch|minor|major]   (default: patch)
set -euo pipefail

bump="${1:-patch}"
case "$bump" in
  patch | minor | major) ;;
  *)
    echo "Usage: $0 [patch|minor|major]" >&2
    exit 2
    ;;
esac

branch="$(git rev-parse --abbrev-ref HEAD)"
if [[ "$branch" != "main" ]]; then
  echo "✗ On branch '$branch'. Switch to main first." >&2
  exit 1
fi

dirty="$(git status --porcelain)"
if [[ -n "$dirty" ]]; then
  echo "✗ Uncommitted changes in the worktree; commit or stash them first:" >&2
  echo "$dirty" >&2
  exit 1
fi

echo "Fetching origin/main..."
git fetch --quiet origin main

read -r ahead behind < <(git rev-list --left-right --count HEAD...origin/main)
if ((ahead > 0)); then
  echo "✗ $ahead local commit(s) not pushed; the release would not include them." >&2
  echo "  Push first: git push" >&2
  exit 1
fi
if ((behind > 0)); then
  echo "! Local main is $behind commit(s) behind origin/main; releasing origin/main (pulled at the end)."
else
  echo "✓ main in sync with origin/main ($(git rev-parse --short HEAD))"
fi

started="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
echo "Starting Prepare Release ($bump)..."
gh workflow run prepare-release.yaml -f bump_type="$bump"

# Wait for the run this dispatch created, not an older one.
run_id=""
for _ in $(seq 30); do
  run_id="$(gh run list --workflow prepare-release.yaml --event workflow_dispatch -L 1 \
    --json databaseId,createdAt -q ".[] | select(.createdAt >= \"$started\") | .databaseId")"
  [[ -n "$run_id" ]] && break
  sleep 2
done
if [[ -z "$run_id" ]]; then
  echo "✗ Could not find the dispatched run. Check: gh run list --workflow prepare-release.yaml" >&2
  exit 1
fi

gh run watch "$run_id" --exit-status
git pull --ff-only

tag="$(git describe --tags --abbrev=0)"
echo "✓ Tagged $tag. Release build: gh run list --workflow flutter-ci.yaml -L 1"
