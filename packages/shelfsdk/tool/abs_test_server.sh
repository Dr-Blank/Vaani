#!/usr/bin/env bash
# Throwaway Audiobookshelf server for contract tests and fixture recording.
#
#   tool/abs_test_server.sh up <tag>     start, seed, print ABS_URL
#   tool/abs_test_server.sh down <tag>   remove container and volumes
#
# Works with a local Docker daemon (CI) or a remote one:
#   DOCKER_HOST=ssh://docker-host ABS_HOST=docker-host ABS_BIND=0.0.0.0 \
#     tool/abs_test_server.sh up 2.26.0
# Media lives in Docker volumes, not bind mounts, so a remote daemon works too.
# The port binds to localhost unless ABS_BIND says otherwise.
# ACCESS_TOKEN_EXPIRY (seconds), if set, is passed to the server, e.g. 60 to
# check that clients survive token expiry.
#
# Users are fixed and public: root/root (admin) and listener/listener. The
# server is disposable and holds only generated silence.
set -euo pipefail

cmd=${1:?usage: $0 up|down <tag>}
tag=${2:?usage: $0 up|down <tag>}
image=${ABS_IMAGE:-ghcr.io/advplyr/audiobookshelf}:$tag
host=${ABS_HOST:-localhost}
bind=${ABS_BIND:-127.0.0.1}
name=vaani-test-abs-${tag//[^a-zA-Z0-9_.-]/-}
labels=(--label vaani.test-server=true
  --label "vaani.purpose=Vaani contract tests, disposable; safe to stop")

down() {
  docker rm -f "$name" >/dev/null 2>&1 || true
  docker volume rm "$name-books" "$name-podcasts" >/dev/null 2>&1 || true
}

if [[ $cmd == down ]]; then
  down
  exit 0
fi
[[ $cmd == up ]] || { echo "unknown command: $cmd" >&2; exit 2; }

down
docker volume create "${labels[@]}" "$name-books" >/dev/null
docker volume create "${labels[@]}" "$name-podcasts" >/dev/null

# Seconds of silence; the ABS image ships ffmpeg, so no other image is needed.
docker run --rm --entrypoint sh \
  -v "$name-books:/books" -v "$name-podcasts:/podcasts" "$image" -c '
set -e
# silence <seconds> [ffmpeg args...] <output>
silence() {
  s=$1
  shift
  ffmpeg -nostdin -loglevel error -y -f lavfi -i "anullsrc=r=22050:cl=mono:d=$s" "$@"
}

# Single-file M4B with chapters, in a series.
d="/books/Ada Writer/The Test Series/First Book"
mkdir -p "$d"
cat > /tmp/chapters.txt <<EOF
;FFMETADATA1
title=First Book
artist=Ada Writer
album_artist=Ada Writer
album=First Book
composer=Nora Reader
genre=Fantasy
date=2020
[CHAPTER]
TIMEBASE=1/1000
START=0
END=10000
title=Opening
[CHAPTER]
TIMEBASE=1/1000
START=10000
END=20000
title=Middle
[CHAPTER]
TIMEBASE=1/1000
START=20000
END=30000
title=Ending
EOF
silence 30 -i /tmp/chapters.txt -map_metadata 1 -map_chapters 1 -c:a aac "$d/First Book.m4b"
cat > "$d/metadata.json" <<EOF
{"title":"First Book","subtitle":"A Test","authors":["Ada Writer"],
 "narrators":["Nora Reader"],"series":["The Test Series #1"],
 "genres":["Fantasy"],"tags":["fixture"],"publishedYear":"2020",
 "publisher":"Silence Press","description":"<p>Thirty seconds of quiet.</p>",
 "isbn":"9780000000001","asin":"B000000001","language":"en","explicit":false}
EOF

# Multi-file MP3 book, second in the series.
d="/books/Ada Writer/The Test Series/Second Book"
mkdir -p "$d"
for i in 1 2 3; do
  silence 10 -metadata title="Part $i" -metadata track="$i/3" \
    -metadata artist="Ada Writer" -metadata album="Second Book" \
    -c:a libmp3lame "$d/Part 0$i.mp3"
done
cat > "$d/metadata.json" <<EOF
{"title":"Second Book","authors":["Ada Writer"],"narrators":["Nora Reader"],
 "series":["The Test Series #2"],"genres":["Fantasy"],"language":"en"}
EOF

# Standalone book by two authors, outside any series.
d="/books/Bo Coauthor/Standalone"
mkdir -p "$d"
silence 20 -metadata title="Standalone" -metadata artist="Bo Coauthor, Ada Writer" \
  -c:a libmp3lame "$d/Standalone.mp3"
cat > "$d/metadata.json" <<EOF
{"title":"Standalone","authors":["Bo Coauthor","Ada Writer"],
 "genres":["Mystery"],"explicit":true}
EOF

# Podcast with three local episodes.
d="/podcasts/Quiet Cast"
mkdir -p "$d"
for i in 1 2 3; do
  silence 15 -metadata title="Episode $i" -metadata track="$i" \
    -metadata artist="Quiet Host" -metadata album="Quiet Cast" \
    -c:a libmp3lame "$d/Episode $i.mp3"
done
'

docker run -d --rm --name "$name" "${labels[@]}" -p "$bind::80" \
  ${ACCESS_TOKEN_EXPIRY:+-e "ACCESS_TOKEN_EXPIRY=$ACCESS_TOKEN_EXPIRY"} \
  -v "$name-books:/audiobooks:ro" -v "$name-podcasts:/podcasts:ro" \
  "$image" >/dev/null
port=$(docker port "$name" 80/tcp | head -1 | sed 's/.*://')
url=http://$host:$port

for _ in $(seq 60); do
  curl -sf "$url/healthcheck" >/dev/null 2>&1 && break
  sleep 1
done
curl -sf "$url/healthcheck" >/dev/null || { echo "server did not start" >&2; docker logs "$name" >&2; exit 1; }

curl -sf -X POST "$url/init" -H 'Content-Type: application/json' \
  -d '{"newRoot":{"username":"root","password":"root"}}' >/dev/null

# Newer servers return accessToken, older ones only user.token.
token() {
  curl -sf -X POST "$url/login" -H 'Content-Type: application/json' \
    -H 'x-return-tokens: true' -d "{\"username\":\"$1\",\"password\":\"$1\"}" |
    jq -r '.user.accessToken // .user.token'
}
api() { # api <token> <method> <path> [json]
  curl -sf -X "$2" "$url$3" -H "Authorization: Bearer $1" \
    -H 'Content-Type: application/json' ${4:+-d "$4"}
}

root=$(token root)
books=$(api "$root" POST /api/libraries \
  '{"name":"Books","mediaType":"book","provider":"audible","folders":[{"fullPath":"/audiobooks"}]}' | jq -r .id)
podcasts=$(api "$root" POST /api/libraries \
  '{"name":"Podcasts","mediaType":"podcast","provider":"itunes","icon":"podcast","folders":[{"fullPath":"/podcasts"}]}' | jq -r .id)

wait_items() { # wait_items <library> <count>
  for _ in $(seq 60); do
    n=$(api "$root" GET "/api/libraries/$1/items?limit=1" | jq -r .total)
    [[ $n -ge $2 ]] && return 0
    sleep 1
  done
  echo "library $1 has $n items, expected $2" >&2
  exit 1
}
api "$root" POST "/api/libraries/$books/scan" >/dev/null
wait_items "$books" 3
api "$root" POST "/api/libraries/$podcasts/scan" >/dev/null
wait_items "$podcasts" 1

api "$root" POST /api/users '{"username":"listener","password":"listener","type":"user","isActive":true,
  "permissions":{"download":true,"update":false,"delete":false,"upload":false,
  "accessAllLibraries":true,"accessAllTags":true,"accessExplicitContent":true}}' >/dev/null

# Listener state, so progress, bookmarks, lists and stats are not empty.
me=$(token listener)
item() { api "$me" GET "/api/libraries/$1/items?sort=media.metadata.title" | jq -r ".results[$2].id"; }
first=$(item "$books" 0)
second=$(item "$books" 1)
podcast=$(item "$podcasts" 0)
episode=$(api "$me" GET "/api/items/$podcast" | jq -r '.media.episodes[0].id')

api "$me" PATCH "/api/me/progress/$first" '{"currentTime":12,"duration":30,"progress":0.4}' >/dev/null
api "$me" PATCH "/api/me/progress/$second" '{"isFinished":true}' >/dev/null
api "$me" PATCH "/api/me/progress/$podcast/$episode" '{"currentTime":5,"duration":15,"progress":0.33}' >/dev/null
api "$me" POST "/api/me/item/$first/bookmark" '{"time":12,"title":"Good bit"}' >/dev/null

session=$(api "$me" POST "/api/items/$first/play" \
  '{"deviceInfo":{"clientName":"Vaani","clientVersion":"0.0.0","deviceId":"fixture"},"supportedMimeTypes":["audio/mp4","audio/mpeg"],"mediaPlayer":"fixture"}' | jq -r .id)
api "$me" POST "/api/session/$session/close" '{"currentTime":12,"timeListened":12}' >/dev/null

api "$root" POST /api/collections \
  "{\"libraryId\":\"$books\",\"name\":\"Favourites\",\"description\":\"Fixture collection\",\"books\":[\"$first\",\"$second\"]}" >/dev/null
api "$me" POST /api/playlists \
  "{\"libraryId\":\"$podcasts\",\"name\":\"Queue\",\"items\":[{\"libraryItemId\":\"$podcast\",\"episodeId\":\"$episode\"}]}" >/dev/null

echo "ABS_URL=$url"
