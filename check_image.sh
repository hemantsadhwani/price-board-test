#!/usr/bin/env bash
# Start an image and ask it one question. Used by ci.yml and publish.yml, and by you.
#   bash check_image.sh price-board:try
set -euo pipefail
IMAGE="$1"

docker rm -f price-check >/dev/null 2>&1 || true
docker run -d --name price-check -p 8081:8080 "$IMAGE" >/dev/null
trap 'docker rm -f price-check >/dev/null' EXIT

for _ in $(seq 1 15); do
  if curl -fsS http://localhost:8081/health 2>/dev/null; then
    echo "  <- the container answered"
    exit 0
  fi
  sleep 1
done

echo "No answer after 15 seconds. The container's own log:"
docker logs price-check
exit 1
