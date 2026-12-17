#!/usr/bin/env bash
# Contract test against a throwaway Audiobookshelf server.
#
#   tool/contract_test.sh <tag>      e.g. 2.26.0, latest, edge, v3
#
# Starts the server with tool/abs_test_server.sh, runs the contract test
# (strict: any drift fails), and always tears the server down. Run it from
# packages/shelfsdk. Replies land in $ABS_RESPONSES_DIR when set.
# For a remote Docker daemon, set what abs_test_server.sh documents:
#   DOCKER_HOST=ssh://docker-host ABS_HOST=docker-host ABS_BIND=0.0.0.0 \
#     tool/contract_test.sh latest
set -euo pipefail

tag=${1:?usage: $0 <tag>}
cd "$(dirname "$0")/.."

trap 'tool/abs_test_server.sh down "$tag"' EXIT
url=$(tool/abs_test_server.sh up "$tag" | sed -n 's/^ABS_URL=//p')
[[ -n $url ]] || { echo "no ABS_URL from abs_test_server.sh" >&2; exit 1; }

# fvm locally; plain dart in CI.
dart=(dart)
command -v fvm >/dev/null && [[ -z ${CI:-} ]] && dart=(fvm dart)
ABS_URL=$url "${dart[@]}" test --tags contract --reporter expanded
