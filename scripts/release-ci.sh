#!/usr/bin/env bash
# Cut a release on GitHub, for when the signing key is not at hand: the
# "Prepare Release" workflow bumps the version as github-actions[bot], tags
# vX.Y.Z and triggers the CI release build. With the key, use
# scripts/release.sh instead, which signs the commit and the tag.
#
# Usage: scripts/release-ci.sh [auto|patch|minor|major]   (default: auto)
#
# auto picks the bump from the Conventional Commits on origin/main since the
# last tag: a breaking change is major (minor before 1.0.0), a feat is minor,
# anything else is patch.
set -euo pipefail

bump="${1:-auto}"
case "$bump" in
  auto | patch | minor | major) ;;
  *)
    echo "Usage: $0 [auto|patch|minor|major]" >&2
    exit 2
    ;;
esac

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo"
# shellcheck source=lib/suggest-bump.sh
source scripts/lib/suggest-bump.sh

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
git fetch --quiet --tags origin main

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

if [[ "$bump" == auto ]]; then
  if ! last="$(git describe --tags --abbrev=0 --match 'v[0-9]*' origin/main 2>/dev/null)"; then
    echo "✗ No previous release tag; pass the bump explicitly." >&2
    exit 1
  fi
  current="$(git show origin/main:pubspec.yaml | sed -n 's/^version:[[:space:]]*//p' | head -n1)"
  if ! bump="$(suggest_bump "${last}..origin/main" "${current%%.*}")"; then
    echo "✗ No commits since ${last}; nothing to release." >&2
    exit 1
  fi
  if [[ -t 0 ]]; then
    read -r -p "Release a $bump bump of ${current} via CI? [y/N] " answer
    if [[ ! "$answer" =~ ^[Yy]$ ]]; then
      echo "Aborted; nothing dispatched."
      exit 1
    fi
  fi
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
