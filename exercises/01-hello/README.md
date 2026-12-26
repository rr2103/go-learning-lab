# Exercise 01: Hello Go

## Goal

Run a Go program inside the development container and understand the shape of a minimal Go executable.

## Tasks

1. Start the environment with `make up`.
2. Enter the container with `make shell`.
3. Run `go version` and `go env GOOS GOARCH`. Confirm it reports Linux and ARM64 on an Apple Silicon setup.
4. Run `go run ./exercises/01-hello`.
5. Change the greeting and run it again.
6. Run `go test ./...`.

## Think about

- What does `package main` mean?
- Why does an executable need `func main()`?
- What does `go run` do?
- Why is the source directory mounted into the container?
