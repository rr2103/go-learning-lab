# Go Learning Lab

A hands-on, container-first curriculum for learning Go, progressing from programming fundamentals to data structures and algorithms, then backend engineering and system design.

## Learning path

Follow the [Structured Go Learning Roadmap](docs/learning-roadmap.md) in order:

1. **Go fundamentals** — learn programming concepts and Go from the beginning; finish with a tested CLI project.
2. **Data structures and algorithms** — learn complexity, implement core structures and algorithms, and practise explaining correctness and trade-offs.
3. **Backend and system design with Go** — build HTTP services, work with concurrency and databases, then progress to reliability, performance, and distributed systems.

The roadmap includes lesson objectives, exercises, exit criteria, engineering rules, and links to official Go documentation and MIT's free 6.006 algorithms course. Do not skip ahead just because a topic looks familiar; meet the exit criteria first.

## Principles

- **All Go tooling runs inside Linux containers.** Do not install Go on the macOS host.
- Start with the Go standard library; add dependencies when they solve a real need.
- Write tests as you learn, not after the implementation.
- Measure before optimizing. Keep benchmark and profiling results with the code.
- Explain trade-offs in your own words in the learning log.
- Correctness and understanding matter more than speed.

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

## First exercise

Start with [Exercise 01: Hello Go](exercises/01-hello/README.md), then follow the roadmap sequentially.

## Projects and progress

- [Longer project sequence](projects/README.md)
- [Learning log](docs/learning-log.md)
- [Structured Go Learning Roadmap](docs/learning-roadmap.md)
- [Obsidian learning and progress tracking plan](docs/obsidian-learning-system.md)
- [Set up the local Obsidian vault](docs/obsidian-vault-setup.md)
- [Go learning coach skill](.claude/skills/go-learning-coach/SKILL.md)
- [Obsidian vault maintainer skill](.claude/skills/obsidian-vault-maintainer/SKILL.md)

## References

The roadmap contains the curated reading list. The primary starting points are:

- [Go Learn](https://go.dev/learn/)
- [Go tutorials](https://go.dev/doc/tutorial/)
- [A Tour of Go](https://go.dev/tour/)
- [Go specification](https://go.dev/ref/spec)
- [MIT 6.006: Introduction to Algorithms](https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/)
