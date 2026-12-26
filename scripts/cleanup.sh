#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

REMOVE_VOLUMES=0
STOP_MACHINE=0

usage() {
  cat <<'USAGE'
Usage: bash scripts/cleanup.sh [options]

Options:
  --volumes       Also delete this Compose project's named volumes (DESTRUCTIVE).
  --stop-machine  Stop the Podman machine after the Compose project is stopped.
  -h, --help      Show this help.

Default behavior stops/removes this project's containers and network but preserves
PostgreSQL and Redis data volumes. The script never prunes global Podman resources.
USAGE
}

while (($#)); do
  case "$1" in
    --volumes) REMOVE_VOLUMES=1 ;;
    --stop-machine) STOP_MACHINE=1 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

if ! command -v podman >/dev/null 2>&1; then
  echo "Error: Podman CLI was not found." >&2
  exit 1
fi

if ! podman info >/dev/null 2>&1; then
  echo "Podman is not running; nothing in this project can be stopped."
  if ((STOP_MACHINE)); then
    echo "Podman machine is already stopped or unavailable."
  fi
  exit 0
fi

if ((REMOVE_VOLUMES)); then
  cat <<'WARNING'
WARNING: this deletes the PostgreSQL and Redis named volumes for this Compose
project. Database contents cannot be recovered unless you have a backup.
WARNING
  read -r -p 'Type DELETE to confirm volume deletion: ' confirmation
  if [[ "$confirmation" != "DELETE" ]]; then
    echo "Confirmation did not match. No resources were removed."
    exit 1
  fi
  podman compose down --volumes
else
  echo "Stopping this project and preserving database volumes..."
  podman compose down
fi

if ((STOP_MACHINE)); then
  echo "Stopping the Podman machine..."
  podman machine stop
fi

echo "Cleanup complete."
