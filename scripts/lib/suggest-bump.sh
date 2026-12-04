# Sourced by the release scripts.
#
# suggest_bump <range> <current-major>
#
# Picks the semver bump from the Conventional Commits in <range>: a breaking
# change is major (minor while the version is 0.x), a feat is minor, anything
# else is patch. Prints the bump on stdout and the commits that decided it on
# stderr. Returns 1 when the range has no commits.

suggest_bump() {
  local range="$1" major="$2" breaking features

  if [ -z "$(git rev-list "$range")" ]; then
    return 1
  fi

  # git log --grep matches per line, so a footer is found anywhere in the body.
  breaking="$(git log -E --format='  %h %s' \
    --grep='^[[:alnum:]]+(\([^)]*\))?!:' --grep='^BREAKING[ -]CHANGE:' "$range")"
  features="$(git log -E --format='  %h %s' --grep='^feat(\([^)]*\))?!?:' "$range")"

  if [ -n "$breaking" ]; then
    if [ "$major" = 0 ]; then
      echo "auto: minor, breaking changes (0.x, so not major):" >&2
      echo minor
    else
      echo "auto: major, breaking changes:" >&2
      echo major
    fi
    echo "$breaking" >&2
  elif [ -n "$features" ]; then
    echo "auto: minor, features:" >&2
    echo "$features" >&2
    echo minor
  else
    echo "auto: patch, no features or breaking changes" >&2
    echo patch
  fi
}
