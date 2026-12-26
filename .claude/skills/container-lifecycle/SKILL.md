---
name: container-lifecycle
description: Start, inspect, stop, or safely reset the Go Learning Lab Podman environment. Use when the user asks to start the lab, clean up containers, reclaim resources, reset local databases, or troubleshoot this repository's container lifecycle.
---

# Go Learning Lab container lifecycle

Use this skill for the Podman Compose environment in this repository. All Go tooling and application dependencies must remain inside containers; do not install Go, PostgreSQL, or Redis directly on the macOS host.

## Locate the repository

Run commands from the repository root. If the current working directory is elsewhere, locate the repository and change into it before invoking scripts.

## Start the environment

Use the startup script:

```bash
bash scripts/start.sh
```

The script checks that Podman is available, attempts to start the Podman machine if necessary, verifies that `podman compose` works, builds the Go development image, starts the Compose services, and prints their status.

Then enter the development container:

```bash
podman compose exec go-dev bash
```

Run Go commands inside that container, for example `go version`, `go test ./...`, and `go vet ./...`.

## Normal cleanup (preserve data)

Use:

```bash
bash scripts/cleanup.sh
```

This runs `podman compose down` for this project. It removes this project's containers and network but preserves named PostgreSQL and Redis volumes. This is the default and preferred cleanup behavior.

To also release the Podman VM's memory after stopping the project:

```bash
bash scripts/cleanup.sh --stop-machine
```

## Destructive reset (explicit consent required)

Only when the user explicitly asks to delete/reset the local database data, explain that PostgreSQL and Redis named volumes will be permanently deleted. Then run:

```bash
bash scripts/cleanup.sh --volumes
```

The script requires the user to type `DELETE` before it removes volumes. Do not bypass this confirmation, pipe confirmation into it, or run `podman compose down -v` directly to avoid the safeguard.

The optional combination `bash scripts/cleanup.sh --volumes --stop-machine` deletes this project's volumes and then stops the Podman machine; only use it after the same explicit confirmation.

## Safety rules

- Never run global prune commands as part of routine cleanup.
- Never delete named volumes unless the user explicitly requests a destructive reset and confirms the data-loss warning.
- Do not run `podman system prune --all --volumes`; it can affect unrelated projects and data.
- Do not remove the Podman machine as part of ordinary cleanup.
- If Podman is unavailable, report the error and ask the user to check `podman machine list`; do not silently continue.
- Before destructive operations, state exactly which data will be lost.
