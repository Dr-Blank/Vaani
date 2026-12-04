#!/usr/bin/env bash
# Bump the version in pubspec.yaml (and the build number), commit it as
# chore(release), and create the matching signed vX.Y.Z tag. Nothing is
# pushed: push with the 'Release: Push Tags to Origin' task, and the tag push
# starts the CI release build.
#
# Usage: scripts/release.sh <auto|major|minor|patch|X.Y.Z>   (default: auto)
#
# auto picks the bump from the Conventional Commits since the last tag: a
# breaking change is major (minor before 1.0.0), a feat is minor, anything
# else is patch.
#
# Away from this machine, scripts/release-ci.sh has the Prepare Release
# workflow do the same on GitHub.
set -euo pipefail

usage="usage: release.sh <auto|major|minor|patch|X.Y.Z>"
bump="${1:-auto}"

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo"
# shellcheck source=lib/suggest-bump.sh
source scripts/lib/suggest-bump.sh

if [ -n "$(git status --porcelain)" ]; then
  echo "✗ working tree not clean, commit or stash changes first" >&2
  exit 1
fi

branch="$(git symbolic-ref --quiet --short HEAD || true)"
if [ "$branch" != main ]; then
  echo "✗ releases are cut from main, currently on ${branch:-a detached HEAD}" >&2
  exit 1
fi

# Unpushed local commits are fine, they go out with the tag.
git fetch --quiet --tags origin main
behind="$(git rev-list --count HEAD..origin/main)"
if [ "$behind" -gt 0 ]; then
  echo "✗ main is ${behind} commit(s) behind origin/main, pull first" >&2
  exit 1
fi

current="$(sed -n 's/^version:[[:space:]]*//p' pubspec.yaml | head -n1)"
if [[ ! "$current" =~ ^([0-9]+)\.([0-9]+)\.([0-9]+)\+([0-9]+)$ ]]; then
  echo "✗ pubspec.yaml version '${current}' is not X.Y.Z+N" >&2
  exit 1
fi
major="${BASH_REMATCH[1]}" minor="${BASH_REMATCH[2]}" patch="${BASH_REMATCH[3]}"
build="${BASH_REMATCH[4]}"

if [ "$bump" = auto ]; then
  if ! last="$(git describe --tags --abbrev=0 --match 'v[0-9]*' 2>/dev/null)"; then
    echo "✗ no previous release tag, pass the bump or version explicitly" >&2
    exit 1
  fi
  if ! bump="$(suggest_bump "${last}..HEAD" "$major")"; then
    echo "✗ no commits since ${last}, nothing to release" >&2
    exit 1
  fi
fi

case "$bump" in
  major) version="$((major + 1)).0.0" ;;
  minor) version="${major}.$((minor + 1)).0" ;;
  patch) version="${major}.${minor}.$((patch + 1))" ;;
  [0-9]*.[0-9]*.[0-9]*) version="$bump" ;;
  *)
    echo "$usage" >&2
    exit 1
    ;;
esac

new="${version}+$((build + 1))"
tag="v${version}"

if git rev-parse -q --verify "refs/tags/${tag}" >/dev/null; then
  echo "✗ tag ${tag} already exists" >&2
  exit 1
fi

if [ -t 0 ]; then
  read -r -p "Release ${tag} (${current} → ${new})? [y/N] " answer
  if [[ ! "$answer" =~ ^[Yy]$ ]]; then
    echo "aborted, nothing changed"
    exit 1
  fi
fi

sed -i "s/^version:.*/version: ${new}/" pubspec.yaml

message="chore(release): bump version to ${tag}"
git add pubspec.yaml
if ! git commit -S -m "$message"; then
  echo "✗ commit failed, pubspec.yaml is staged. Finish by hand:" >&2
  echo "  git commit -S -m \"${message}\" && git tag -s ${tag} -m ${tag}" >&2
  exit 1
fi
if ! git tag -s "$tag" -m "$tag"; then
  echo "✗ tag failed, the release commit is made. Finish by hand:" >&2
  echo "  git tag -s ${tag} -m ${tag}" >&2
  exit 1
fi

echo "✓ ${current} → ${new}, tagged ${tag} (signed)"
echo "  publish: 'Release: Push Tags to Origin' task, or git push --follow-tags origin main"
echo "  the tag push starts the CI release build"
