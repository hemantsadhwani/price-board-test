#!/usr/bin/env bash
# The "server" of this lab: run whatever image has the label "live". Nothing is built here.
#   bash run_release.sh ghcr.io/<you>/price-board
set -euo pipefail
IMAGE="$1"

docker pull --quiet "$IMAGE:live" >/dev/null
FINGERPRINT=$(docker inspect --format '{{index .RepoDigests 0}}' "$IMAGE:live")

docker rm -f price-board >/dev/null 2>&1 || true
docker run -d --name price-board -p 8080:8080 "$FINGERPRINT" >/dev/null
sleep 3
echo "Running $FINGERPRINT"
curl -fsS http://localhost:8080/health
echo
