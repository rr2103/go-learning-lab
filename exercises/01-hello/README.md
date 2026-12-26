# Exercise 01: Hello Go

## Goal

Run a Go program inside the development container and understand the shape of a minimal Go executable.

## Start the environment

Run these commands from the repository root on your Mac:

```bash
bash scripts/start.sh
```

This starts the Go development container and the PostgreSQL and Redis services. You do not need `make up` or `make shell`; those Makefile targets do not exist.

To open a shell in the Go development container:

```bash
podman compose exec go-dev bash
```

Alternatively, run individual Go commands from your Mac without opening an interactive shell by prefixing them with `podman compose exec go-dev`.

## Tasks

1. From the repository root, start the environment with `bash scripts/start.sh`.
2. Enter the development container with `podman compose exec go-dev bash`.
3. Inside the container, run `go version` and `go env GOOS GOARCH`. Confirm it reports Linux and ARM64 on an Apple Silicon setup.
4. From the repository root inside the container, run `go run ./exercises/01-hello`.
5. Change the greeting and run it again.
6. Run `go test ./...`.

You can also run the checks directly from the host terminal:

```bash
podman compose exec go-dev go test ./...
```

## Think about

- What does `package main` mean?
- Why does an executable need `func main()`?
- What does `go run` do?
- Why is the source directory mounted into the container?
