# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Development Environment

### Container-Based Development

This lab uses container-based development exclusively. All Go tooling runs inside Linux containers, not on the macOS host.

**Commands to run Go tools:**
```bash
# Execute commands inside the dev container
podman compose exec go-dev <command>

# Common workflow examples
podman compose up -d --build            # Start/ensure environment
podman compose exec go-dev bash         # Enter container
shutdown: podman compose down         # Stop environment

# Go toolchain commands
podman compose exec go-dev go test ./...
podman compose exec go-dev go vet ./...
podman compose exec go-dev gofmt -w .
podman compose exec go-dev make check     # Run all checks
podman compose exec go-dev go run <path>  # Run a program
podman compose exec go-dev go build ./... # Build all packages
```

### Makefile Targets (run inside container)

- `make test` - Run all tests with `go test ./...`
- `make fmt` - Format code with `gofmt -w .`
- `make vet` - Run static analysis with `go vet ./...`
- `make check` - Run fmt, vet, and test in sequence

## Architecture and Structure

### Project Layout

```
go-learning-lab/
├── exercises/           # Learning exercises (09_ exercises/01-hello, etc.)
│   ├── 01-hello/       # Hello World exercise
│   │   ├── main.go     # Simple executable
│   │   └── main_test.go # Starter test file
│   └── ...             # Additional exercises
├── projects/           # Production-style projects (09 projects)
│   └── README.md      # Project sequence overview
├── docs/               # Documentation and learning logs
│   └── learning-log.md # Session notes and progress tracking
├── .devcontainer/      # VS Code dev container configuration
│   └── devcontainer.json
├── compose.yaml       # Podman compose for container setup
├── Dockerfile         # Go development container
├── Makefile           # Development tooling
├── go.mod             # Go module definition
├── .gitignore         # Git ignore patterns
└── .github/workflows/ # CI/CD pipeline
```

### Code Organization Patterns

**All code follows these patterns:**

1. **Package Structure:** `package main` for executables, `package <name>` for libraries
2. **Testing:** Tests are co-located with source code (`main_test.go`)
3. **Testing Philosophy:** Write tests before implementation, test normal cases, boundaries, and failures
4. **Concurrency:** Use goroutines and channels for concurrent operations
5. **Error Handling:** Return errors explicitly, don't panic in production code
6. **Formatting:** Code is formatted with `gofmt -w .`

### Curriculum Stages

The project follows a structured learning path:

1. **0. Environment** - Containers, toolchain, modules, Git
2. **1. Fundamentals** - Types, control flow, functions, slices, maps, structs
3. **2. Go Design** - Methods, pointers, interfaces, errors, packages, generics
4. **3. Testing** - Unit tests, table tests, coverage, fuzzing
5. **4. Concurrency** - Goroutines, channels, sync primitives, context
6. **5. HTTP** - net/http, handlers, middleware, JSON
7. **6. Persistence** - SQL, PostgreSQL, transactions, migrations
8. **7. Caching** - Redis, TTL, invalidation, consistency
9. **8. Performance** - Benchmarks, pprof, allocations, profiling
10. **9. Distributed Systems** - Queues, retries, idempotency, resilience

Each stage builds on the previous one. Complete exercises in order.

### Project Sequence (From projects/README.md)

1. **CLI task tracker** - Command-line flags, files, JSON, validation, errors
2. **REST API** - net/http, routing, JSON, middleware, graceful shutdown
3. **Concurrent worker pool** - Goroutines, channels, cancellation, race testing
4. **Persistent service** - PostgreSQL, SQL, migrations, transactions
5. **Cache layer** - Redis, TTL, invalidation, consistency trade-offs
6. **Job processing service** - Retries, idempotency, dead-letter handling
7. **In-memory cache** - Concurrency safety, eviction policies, profiling

### Docker Compose Services

- `go-dev` - Go development container with all tools
- `postgres` - PostgreSQL database (go_learning)
- `redis` - Redis cache

The dev container exposes ports: 8080 (application), 5432 (PostgreSQL), 6379 (Redis), 2345 (Delve debugger)

### Key Dependencies and Tools

- Go version: 1.27.0
- PostgreSQL 17-alpine
- Redis 7-alpine
- Delve debugger for debugging
- gopls language server for IDE integration

## Testing Workflow

### Standard Test Commands

```bash
# Run all tests
podman compose exec go-dev go test ./...

# Run tests with race detector (recommended)
podman compose exec go-dev go test -race ./...

# Run tests with coverage
podman compose exec go-dev go test -coverprofile=coverage.out ./...
go tool cover -html=coverage.out

# Run a specific test
podman compose exec go-dev go test -v ./path/to/package

# Table-driven tests are the preferred pattern
```

### Test Structure

Every test file:
- Uses `package <name>` matching the source package
- Uses `*testing.T` parameter for test functions
- Tests normal cases, edge cases, and error conditions
- Uses table-driven tests for parameterized testing

## Code Quality and Style

### Formatting

All code must pass:
```bash
podman compose exec go-dev gofmt -w .
```

### Static Analysis

```bash
podman compose exec go-dev go vet ./...
```

### Full Quality Check

```bash
podman compose exec go-dev make check
```

## Git Operations

### Branching Strategy

- Use the `main` branch for production-ready code
- Create feature branches for exercises and development
- Use descriptive branch names (e.g., `feature/07-caching`)

### Commit Messages

Follow conventional commit style:
- `feat: add new feature`
- `fix: resolve bug in XYZ`
- `docs: update learning log`
- `test: add tests for function`

## Learning Resources

- Official documentation: https://go.dev/doc/effective_go
- Playground: https://go.dev/play/
- Standard library: https://pkg.go.dev/std
- Concurrency patterns: https://go.dev/tour/concurrency

## Troubleshooting

### Common Issues

1. **Container not starting:** Ensure Podman is running and ports are available
2. **Go commands not found:** Run `podman compose exec go-dev bash` first
3. **Database connection failures:** Check that `postgres` and `redis` are healthy
4. **Code not formatting:** Run `make fmt` or `gofmt -w .`

### Debugging

Use Delve debugger:
```bash
# Start debugger (run inside container)
podman compose exec go-dev dlv debug ./path/to/package

# Attach to running process
podman compose exec go-dev dlv attach <pid>
```