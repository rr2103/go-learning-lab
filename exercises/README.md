# Exercises

Work through these in order. The full syllabus, reading links, exit criteria, and engineering rules are in the [Structured Go Learning Roadmap](../docs/learning-roadmap.md).

## How to use this folder

- Each exercise should build on concepts already taught; do not skip prerequisites.
- Read the concept explanation before attempting the task.
- Write tests for expected behaviour, boundaries, invalid input, and failures.
- Do not introduce topics earlier than their stage (for example, goroutines before the concurrency stage).
- A task is complete only when its acceptance criteria and tests pass and you can explain your implementation.
- Ask for hints and review when stuck; do not copy code that you cannot explain.

## Part 1 — Go fundamentals

| Order | Exercise | Main concepts | Status |
|---|---|---|---|
| 01 | [Hello Go](01-hello/README.md) | Program structure, package main, running Go in the container | Available |
| 02 | 02-values-and-types | Variables, constants, zero values, basic types, conversions | Planned |
| 03 | 03-control-flow | Conditions, switch, loops, boundaries | Planned |
| 04 | 04-functions | Parameters, return values, decomposition, errors | Planned |
| 05 | 05-collections | Arrays, slices, maps, strings, bytes and runes | Planned |
| 06 | 06-structs-and-methods | Structs, methods, pointers, interfaces | Planned |
| 07 | 07-errors-and-packages | Error wrapping, packages, modules, dependencies | Planned |
| 08 | 08-testing | Unit tests, table tests, fuzzing, debugging | Planned |
| 09 | 09-cli-task-manager | Files, JSON, command-line program, integrated project | Planned |

## Part 2 — Data structures and algorithms

| Order | Exercise | Main concepts | Status |
|---|---|---|---|
| 10 | 10-complexity-and-search | Problem decomposition, Big-O, linear and binary search | Planned |
| 11 | 11-linear-structures | Slices, linked lists, stacks, queues, hash tables | Planned |
| 12 | 12-sorting | Sorting algorithms, stability, benchmarking | Planned |
| 13 | 13-trees-and-heaps | Tree traversals, binary search trees, heaps | Planned |
| 14 | 14-graphs | BFS, DFS, topological sort, shortest paths | Planned |
| 15 | 15-recursion-and-dp | Recursion, backtracking, memoization, dynamic programming | Planned |
| 16 | 16-algorithm-toolkit | Tested implementations, complexity notes, benchmarks | Planned |

## Part 3 — Backend engineering and system design

| Order | Exercise | Main concepts | Status |
|---|---|---|---|
| 17 | 17-networking-basics | Processes, TCP, DNS, TLS, HTTP | Planned |
| 18 | 18-http-api | net/http, JSON, validation, middleware, graceful shutdown | Planned |
| 19 | 19-concurrency | Goroutines, channels, mutexes, context, race detector | Planned |
| 20 | 20-postgres | SQL, database/sql, transactions, migrations | Planned |
| 21 | 21-redis-cache | Cache-aside, TTL, invalidation, failure behaviour | Planned |
| 22 | 22-production-readiness | Logs, metrics, tracing, security, retries, idempotency | Planned |
| 23 | 23-performance | Benchmarks, pprof, load testing, profiling | Planned |
| 24 | 24-distributed-jobs | Queues, workers, duplicate delivery, resilience | Planned |
| 25 | 25-system-design-projects | URL shortener, rate limiter, notification service, ingestion | Planned |

**Important:** Only Exercise 01 is currently implemented. The other entries are the intended sequence, not completed lessons. We will author each exercise with explanations, correct worked examples, acceptance criteria, tests, common mistakes, and official references before treating it as ready to learn.
