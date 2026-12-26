# Go Learning Lab

A hands-on, container-first curriculum for learning Go with an emphasis on backend engineering, concurrency, performance, and distributed systems.

## Principles

- **All Go tooling runs inside Linux containers.** Do not install Go on the macOS host.
- Start with the Go standard library; add dependencies when they solve a real need.
- Write tests as you learn, not after the implementation.
- Measure before optimizing. Keep benchmark and profiling results with the code.
- Explain trade-offs in your own words in the learning log.

## Environment

Designed for an Apple Silicon Mac using Podman and VS Code Dev Containers.

### Prerequisites

- Podman and `podman compose`
- VS Code with the Dev Containers extension (optional, recommended)
- Git on the host for cloning and committing

### Start the lab

After cloning, start the complete environment with the helper script:

```bash
bash scripts/start.sh
```

The script checks Podman, starts the Podman machine if needed, builds the development image, and starts Go, PostgreSQL, and Redis. You can also run `podman compose up -d --build` directly.

Attach VS Code using **Dev Containers: Reopen in Container**, or enter the development container:

```bash
podman compose exec go-dev bash
go version
go env GOOS GOARCH
go test ./...
```

Go, gopls, Delve, and build tools are installed in the container. Source code is bind-mounted from the repository. PostgreSQL and Redis are available on the Compose network as `postgres:5432` and `redis:6379`.

### Resource cleanup

Use `bash scripts/cleanup.sh` for normal cleanup; it preserves PostgreSQL and Redis data. Use `bash scripts/cleanup.sh --stop-machine` to also stop the Podman VM. For a deliberate database reset, `bash scripts/cleanup.sh --volumes` requires typing `DELETE` before removing this project's volumes. See [Container resource cleanup](docs/container-cleanup.md) for details.

### Useful commands

Run Go commands through the development container from the macOS terminal. Lifecycle scripts are documented in [scripts/](scripts/) and the [Claude Code container-lifecycle skill](.claude/skills/container-lifecycle/SKILL.md):

```bash
podman compose up -d --build
podman compose exec go-dev bash
podman compose exec go-dev go test ./...
podman compose exec go-dev go vet ./...
podman compose exec go-dev gofmt -w .
podman compose down
```

The optional Makefile targets are intended to run **inside** the dev container:

```bash
podman compose exec go-dev make check
```

To delete database data too, run `podman compose down -v` deliberately.

## Curriculum

| Stage | Topics | Deliverable |
|---|---|---|
| 0. Environment | Containers, toolchain, modules, Git, editor | Reproducible workspace |
| 1. Fundamentals | Types, control flow, functions, slices, maps, structs | CLI task tracker |
| 2. Go design | Methods, pointers, interfaces, errors, packages, generics | Small reusable library |
| 3. Testing | Unit tests, table tests, coverage, fuzzing | Tested package |
| 4. Concurrency | Goroutines, channels, sync primitives, context, race detector | Worker pool |
| 5. HTTP | net/http, handlers, middleware, JSON, graceful shutdown | REST API |
| 6. Persistence | SQL, PostgreSQL, transactions, migrations, pooling | Persistent service |
| 7. Caching | Redis, TTL, invalidation, consistency | Cache-backed endpoint |
| 8. Performance | Benchmarks, pprof, allocations, load testing | Performance report |
| 9. Distributed systems | Queues, retries, idempotency, rate limits, resilience | Job processing service |

There are no fixed deadlines. Move on when you can explain the concepts and complete the exercises without copying a solution.

## Recommended learning loop

1. Read a small section of the official documentation.
2. Attempt the exercise before looking at examples.
3. Add tests for normal cases, boundaries, and failures.
4. Run `gofmt`, `go vet`, and `go test -race ./...`.
5. Record what you learned, what surprised you, and what remains unclear in [the learning log](docs/learning-log.md).

## First exercise

Start with [Exercise 01: Hello Go](exercises/01-hello/README.md). Then continue through the exercises in order.

## Projects

See [projects/README.md](projects/README.md) for the longer build sequence.

## References

- [A Tour of Go](https://go.dev/tour/)
- [Effective Go](https://go.dev/doc/effective_go)
- [Go by Example](https://gobyexample.com/)
- [Go standard library](https://pkg.go.dev/std)
- [Go blog](https://go.dev/blog/)
- [The Go specification](https://go.dev/ref/spec)

## Progress

Track completed stages and session notes in [docs/learning-log.md](docs/learning-log.md).
