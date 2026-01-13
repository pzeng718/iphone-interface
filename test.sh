#!/usr/bin/env bash
# verify-build.sh: Verify the correctness of the Docker build for testbed:latest
set -euo pipefail

docker build -t testbed:latest .
docker run -d --name testbed-temp testbed:latest sleep infinity
docker exec testbed-temp bash -c "[ -d /testbed/.git ] && echo 'Repository cloned'"
docker exec testbed-temp bash -c "cd /testbed && git rev-parse HEAD"  
docker exec testbed-temp bash -c "echo 'Should output e75b6eec7b5082107f7acd5bc1c7936230078794'"
docker exec testbed-temp bash -c "[ -f /testbed/package.json ] && echo 'package.json exists'"
docker rm -f testbed-temp