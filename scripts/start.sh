#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if ! command -v podman >/dev/null 2>&1; then
  echo "Error: Podman CLI was not found. Install Podman Desktop/CLI first." >&2
  exit 1
fi

if ! podman info >/dev/null 2>&1; then
  echo "Podman is not responding; attempting to start the Podman machine..."
  podman machine start
fi

if ! podman info >/dev/null 2>&1; then
  echo "Error: Podman is still unavailable. Check 'podman machine list'." >&2
  exit 1
fi

if ! podman compose version >/dev/null 2>&1; then
  echo "Error: 'podman compose' is unavailable. Install/configure a Compose provider." >&2
  exit 1
fi

echo "Starting Go Learning Lab from: $ROOT_DIR"
podman compose up -d --build
echo
podman compose ps
echo
echo "Ready. Enter the Go container with: podman compose exec go-dev bash"
