# Go Learning Roadmap

This curriculum is deliberately sequenced for someone who is new to Go and wants to become a dependable backend engineer. It has three major parts:

1. **Go and programming fundamentals** — learn to write small, correct programs.
2. **Data structures and algorithms (DSA)** — learn to reason about correctness and efficiency, then implement the ideas in Go.
3. **Backend and system design with Go** — build services, understand their failure modes, and learn to make sound engineering trade-offs.

Do not treat the suggested order as optional. Later topics assume earlier concepts. There are no calendar deadlines: advance when you meet the exit criteria, not because a week has passed.

## How to study

For each lesson:

1. Read the linked primary source for the concept. Do not try to read the whole Go specification from beginning to end.
2. Read the lesson notes and examples in this repository.
3. Predict what a short program will do before running it.
4. Complete the exercise yourself. Start with the simplest correct solution.
5. Write tests for normal input, boundary input, invalid input, and failure paths where applicable.
6. Run the checks listed in the exercise. Do not silence a failing test just to move on.
7. Explain the idea in your own words in `docs/learning-log.md`.

**Learning rule:** never copy a solution you do not understand. If a test fails, first explain what the test expected, what your program actually did, and why. Ask for a hint before asking for the complete answer.

### Standard checks

Run these from the repository root inside the development container, unless an exercise says otherwise:

```bash
gofmt -w .
go vet ./...
go test ./...
```

Use the race detector once you begin concurrency work:

```bash
go test -race ./...
```

The race detector finds races exercised by the test run; it does not prove that a program is race-free. Tests and static checks are evidence, not mathematical proof.

## Part 1 — Go and programming fundamentals

### Stage 0 — Understand the environment and the shape of a program

**Learn**
- What source code, a compiler, a program, a process, a terminal, and a directory are.
- How the repository is organised; what a Go module and `go.mod` are.
- What a package is; the difference between `package main` and an importable package.
- How to run, build, format, and test a Go program.
- How to read compiler errors without guessing.

**Do**
- Complete [Exercise 01: Hello Go](../exercises/01-hello/README.md).
- Run `go version`, `go env`, `go run`, `go build`, and `go test` inside the container.
- Change the program in small steps and observe each result.

**Exit check:** explain, without memorised wording, what happens from saving a `.go` file to seeing its output. You can run the program and its tests from the container.

**Primary reading:** [Getting started with Go](https://go.dev/doc/tutorial/getting-started), [How to write Go code](https://go.dev/doc/code), [Go command documentation](https://go.dev/doc/cmd).

### Stage 1 — Values, variables, and basic types

**Learn**
- Statements, expressions, identifiers, declarations, and scope.
- `var`, `:=`, constants, zero values, and type inference.
- Booleans, strings, integers, floating-point numbers, and conversions.
- The difference between a value's type and its displayed representation.
- Basic input and output using `fmt`.

**Do**
- Exercises: temperature converter; unit converter; simple bill splitter.
- For each, decide the input and output types before coding.
- Handle invalid input explicitly; do not silently turn invalid input into a plausible answer.

**Exit check:** write a small program using variables, conversions, and formatted output, and explain why each variable has its chosen type.

**Primary reading:** [A Tour of Go — Basics](https://go.dev/tour/basics/1), [Go specification](https://go.dev/ref/spec).

### Stage 2 — Decisions and repetition

**Learn**
- Boolean conditions and comparison operators.
- `if`, `else`, `switch`, and `for` (Go's looping construct).
- Loop boundaries, counters, early returns, and avoiding infinite loops.
- The difference between assignment (`=`) and comparison (`==`).

**Do**
- Exercises: grade classifier; leap-year checker; multiplication table; number guessing game.
- Test exact boundaries (for example, the first and last values in a valid range).

**Exit check:** trace a loop by hand, identify its stopping condition, and write branch logic that covers every specified case.

**Primary reading:** [A Tour of Go — Flow control](https://go.dev/tour/flowcontrol/1).

### Stage 3 — Functions and decomposition

**Learn**
- Function declarations, parameters, return values, and multiple return values.
- Local scope, named results (understand them, but do not overuse them), and early returns.
- Breaking a problem into small functions with one clear responsibility.
- The difference between printing a result and returning a result.
- Basic error values and the `error` type.

**Do**
- Refactor earlier exercises so calculations are functions independent of terminal input/output.
- Build a calculator with separate functions for each operation.
- Return errors for invalid operations or invalid inputs; do not use `panic` for ordinary user mistakes.

**Exit check:** explain the inputs, outputs, and possible errors of every function you wrote. You can test a function without launching the whole program.

**Primary reading:** [A Tour of Go — More types: functions](https://go.dev/tour/moretypes/1), [Errors are values](https://go.dev/blog/errors-are-values).

### Stage 4 — Collections: arrays, slices, maps, and strings

**Learn**
- Arrays versus slices; length versus capacity.
- Indexing, slicing, appending, copying, and iteration.
- Slice sharing and the fact that slices refer to an underlying array.
- Maps: lookup, insertion, deletion, zero values, and the comma-ok form.
- Strings are byte sequences; UTF-8 text may use multiple bytes per character. Learn the difference between bytes and runes.
- Nil slices/maps and their behaviour.

**Do**
- Exercises: list statistics; remove duplicates while preserving order; word-frequency counter; basic text analyser.
- Include empty collections, repeated values, and non-ASCII text in tests.
- Draw a small slice's length, capacity, and backing array when investigating append behaviour.

**Exit check:** choose between an array, slice, map, string, and byte slice for a stated task, and explain the trade-off.

**Primary reading:** [A Tour of Go — More types](https://go.dev/tour/moretypes/1), [Go slices: usage and internals](https://go.dev/blog/slices-intro), [Strings, bytes, runes and characters in Go](https://go.dev/blog/strings).

### Stage 5 — Structs, methods, pointers, and interfaces

**Learn**
- Struct types and composite literals.
- Methods and receivers; value receivers versus pointer receivers.
- Pointers, address-of (`&`), dereferencing (`*`), and nil pointers.
- Go passes arguments by value. Understand what a copied slice, map, pointer, or struct means.
- Interfaces are satisfied implicitly; understand the small-interface design style.
- Composition and embedding; do not assume Go uses class inheritance.
- When an interface helps and when a concrete type is simpler.

**Do**
- Build a small library for bank accounts or inventory items.
- Define behaviour using a small interface only when multiple implementations or a real boundary justify it.
- Add tests for mutation, copying, and nil cases.

**Exit check:** explain when a method changes the original value, why a type satisfies an interface, and why an interface is or is not useful in your design.

**Primary reading:** [A Tour of Go — Methods and interfaces](https://go.dev/tour/methods/1), [Effective Go](https://go.dev/doc/effective_go).

### Stage 6 — Errors, packages, modules, and dependency boundaries

**Learn**
- Error handling as ordinary control flow.
- Creating errors, wrapping with `%w`, inspecting with `errors.Is` and `errors.As`.
- Why callers should add useful context without destroying the original error.
- Exported versus unexported identifiers.
- Package responsibilities and import direction.
- Module paths, versions, `go.mod`, `go.sum`, and `go mod tidy`.
- Avoiding unnecessary dependencies and circular package design.

**Do**
- Split the account/inventory program into packages with clear responsibilities.
- Add an error type only when callers need structured information.
- Make one small local module and import it from a separate caller module.

**Exit check:** explain how an error travels from a lower-level function to the caller, and why each package exists.

**Primary reading:** [Tutorial: Create a Go module](https://go.dev/doc/tutorial/create-module), [Go Modules Reference](https://go.dev/ref/mod), [Go blog: Working with Errors in Go 1.13](https://go.dev/blog/go1.13-errors).

### Stage 7 — Testing and debugging as everyday skills

**Learn**
- Tests in `_test.go` files; `TestXxx` functions and the `testing` package.
- Table-driven tests: a useful pattern, not a rule to force onto every test.
- Testable boundaries and dependency injection without overengineering.
- Test helpers, subtests, coverage, and benchmarks.
- Debugging with Delve and reading stack traces.
- Fuzz tests for functions with broad input spaces.
- Property/invariant thinking: what must always remain true?

**Do**
- Add table tests to earlier exercises.
- Test normal cases, empty input, boundaries, invalid input, and error paths.
- Add a fuzz test for a parser or string-processing function.
- Write a benchmark, but do not optimise based only on one noisy measurement.

**Exit check:** given a bug report, write a failing test that reproduces it before fixing the code. Explain what your tests do not cover.

**Primary reading:** [Go testing](https://go.dev/doc/tutorial/add-a-test), [Go fuzzing tutorial](https://go.dev/doc/tutorial/fuzz), [Go diagnostics](https://go.dev/doc/diagnostics).

### Stage 8 — Small complete programs and code quality

**Learn**
- File I/O, buffered I/O, JSON encoding/decoding, and command-line arguments.
- Resource cleanup with `defer`; understand when a deferred operation runs.
- Basic logging and configuration.
- Documentation comments and package documentation.
- Generics: type parameters, constraints, and when generics are useful. Learn this after ordinary types, functions, and interfaces.
- Avoid clever abstractions and premature optimisation.

**Do**
- Build a command-line task tracker that can add, list, complete, and delete tasks.
- Store data in a JSON file first. Handle missing files, malformed JSON, and write failures.
- Keep business logic separate from terminal and file handling.
- Add tests and a README explaining usage and limitations.

**Exit check:** another person can build, run, and use your CLI from the README; the core logic is tested independently of the terminal.

**Primary reading:** [Go by Example](https://gobyexample.com/), [Working with JSON](https://go.dev/doc/tutorial/json), [Go generics tutorial](https://go.dev/doc/tutorial/generics).

### Part 1 graduation project

**Project: Reliable CLI task manager**

Required features:
- Add, list, complete, and remove tasks.
- Validate user input.
- Persist data safely in a local file.
- Return useful errors; no panic for expected failures.
- Unit tests for business logic and file-related failure cases.
- Clear package boundaries and usage documentation.

Do not add a database, web server, goroutines, or third-party framework yet. The goal is to master the foundations.

---

## Part 2 — Data structures and algorithms in Go

Learn the computer science idea first, then implement it in Go. For each topic, write down:
- The operations the data structure supports.
- The expected time and space complexity, including the assumptions.
- The invariants that make the implementation correct.
- Edge cases and tests.
- When you would use the standard library instead of maintaining your own implementation.

### Stage 9 — Problem solving and complexity

**Learn**
- How to translate a problem statement into inputs, outputs, and constraints.
- Brute-force solutions before optimisations.
- Time and space complexity; Big-O, Big-Theta, and Big-Omega at an intuitive level.
- Best, average, and worst cases.
- Amortised analysis, especially for dynamic arrays.
- How input size changes the practical cost of an algorithm.

**Do**
- Count operations for simple loops and nested loops.
- Compare linear search with binary search.
- Explain why binary search requires sorted input and a correct search interval.
- Solve small array and string problems in Go.

**Exit check:** explain the complexity of your own code and identify the assumption behind it.

**Primary reading:** [MIT 6.006 Introduction to Algorithms](https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/), especially its introductory lectures and notes.

### Stage 10 — Linear data structures

**Learn and implement**
- Dynamic arrays and slices (including append/copy behaviour).
- Linked lists: singly and doubly linked.
- Stacks and queues.
- Deques and circular buffers.
- Hash tables conceptually: hashing, collisions, load factor, and resizing.

**Do**
- Implement a simple linked list, stack, and queue for learning.
- Use Go slices for a practical stack/queue where appropriate.
- Use maps for practical key-value lookup; implement a basic hash table only as a learning exercise.
- Test empty, single-element, repeated, and large cases.

**Exit check:** compare array/slice, linked list, stack, queue, and map for insertion, deletion, lookup, memory locality, and practical Go usage.

### Stage 11 — Searching and sorting

**Learn**
- Linear and binary search.
- Stable versus unstable sorting.
- Insertion sort, selection sort, merge sort, and quicksort.
- Partitioning, recursion depth, and worst-case behaviour.
- Why production code should normally use the standard library's sorting facilities.

**Do**
- Implement linear search and binary search.
- Implement insertion sort and merge sort to understand the algorithms.
- Compare your results with Go's `slices.Sort` or `sort` package.
- Benchmark only after correctness tests pass.

**Exit check:** explain when binary search is valid, what stability means, and why a hand-written sort is usually not the production choice.

### Stage 12 — Trees, heaps, and priority queues

**Learn**
- Tree terminology and traversals: preorder, inorder, postorder, and level order.
- Binary search trees and their degeneration.
- Balanced trees conceptually (AVL/red-black); understand why balancing matters.
- Binary heaps and priority queues.
- Tries for prefix lookup.

**Do**
- Implement a binary search tree and traversals.
- Implement a min-heap and max-heap.
- Then study Go's `container/heap` interface and compare your implementation.
- Test duplicates, missing keys, empty structures, and skewed trees.

**Exit check:** choose a tree or heap for a use case and explain the operation costs and limitations.

### Stage 13 — Graphs

**Learn**
- Vertices, edges, directed/undirected, weighted/unweighted graphs.
- Adjacency lists and adjacency matrices.
- Breadth-first search (BFS) and depth-first search (DFS).
- Connected components, cycle detection, and topological ordering.
- Shortest paths: BFS for unweighted graphs, Dijkstra for non-negative weights, and Bellman-Ford when negative edges must be handled.
- Minimum spanning trees at an introductory level.

**Do**
- Model a simple network of services or locations as a graph.
- Implement BFS, DFS, cycle detection, and topological sort.
- Implement Dijkstra and test it against small hand-worked examples.
- State algorithm preconditions clearly; do not use Dijkstra when negative edge weights invalidate its assumptions.

**Exit check:** choose a graph representation and traversal for a problem, explain its complexity, and state the algorithm's preconditions.

### Stage 14 — Recursion, backtracking, and dynamic programming

**Learn**
- Base cases and recursive cases.
- Call stack and recursion depth.
- Backtracking and pruning.
- Overlapping subproblems and optimal substructure.
- Memoization versus tabulation.
- Common one-dimensional and two-dimensional DP patterns.

**Do**
- Solve factorial and Fibonacci to understand recursion, then compare naive recursion with memoization.
- Solve coin change, grid paths, and a simple knapsack problem.
- Explain the state, transition, base case, and answer for every DP solution.

**Exit check:** derive a DP recurrence in plain language before writing code.

### Part 2 graduation project

**Project: Algorithm toolkit and benchmark notebook**

Implement a small set of tested structures and algorithms in separate packages. For each, include:
- A short explanation and invariants.
- Complexity table.
- Unit tests and edge cases.
- Benchmarks for representative input sizes.
- A note comparing the educational implementation with Go's standard library.

Do not claim a benchmark proves universal performance. Record the machine/container environment and input shape.

**Primary DSA course:** [MIT 6.006 — Introduction to Algorithms](https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/). It provides lecture videos, notes, problem sets, and a coherent progression. Use the lectures and notes as the backbone; the exercises in this repository are the Go implementation track.

---

## Part 3 — Backend engineering and system design with Go

System design is not just drawing boxes. First learn what a single service guarantees; then learn how those guarantees change when databases, networks, concurrency, and multiple instances are involved.

### Stage 15 — Operating systems and networking foundations

**Learn**
- Processes, threads, memory, file descriptors, and signals.
- Client/server model, DNS, IP addresses, ports, TCP, TLS, and HTTP.
- Latency, throughput, bandwidth, timeouts, and connection lifecycle.
- What happens when a network call fails or takes too long.

**Do**
- Use simple Go programs to open a TCP connection and make HTTP requests.
- Inspect request/response headers.
- Set client timeouts and handle errors.
- Explain the difference between a connection error, timeout, and HTTP error status.

**Exit check:** trace a request from client to server and identify where latency or failure can occur.

### Stage 16 — HTTP services using the standard library

**Learn**
- HTTP methods, status codes, headers, request bodies, and JSON.
- `net/http`, handlers, `ServeMux`, middleware, and routing.
- Request validation and response design.
- HTTP client reuse, response-body closure, and timeouts.
- Server timeouts, graceful shutdown, and cancellation.
- API versioning and backward compatibility basics.

**Do**
- Build a task API using the standard library `net/http` first.
- Implement create, read, update, and delete endpoints.
- Validate request bodies and return consistent error responses.
- Add handler tests using `net/http/httptest`.
- Add server read/write/idle timeouts and graceful shutdown.

**Exit check:** explain each endpoint's contract, error status, and lifecycle. A malformed request must not crash the process.

**Primary reading:** [net/http package](https://pkg.go.dev/net/http), [Writing Web Applications](https://go.dev/doc/articles/wiki/), [Go RESTful API tutorial](https://go.dev/doc/tutorial/web-service-gin) (read as an additional example; do not skip learning standard-library HTTP first).

### Stage 17 — Concurrency, synchronisation, and cancellation

**Learn**
- Concurrency versus parallelism.
- Goroutines and channels.
- Mutexes, read/write mutexes, wait groups, and atomic operations.
- Data races, deadlocks, starvation, goroutine leaks, and backpressure.
- Context cancellation and deadlines.
- Bounded worker pools and controlled fan-out/fan-in.
- The Go memory model.

**Do**
- Build a bounded worker pool with a fixed number of workers.
- Add cancellation and ensure all goroutines exit.
- Create a deliberately racy example, run `go test -race`, then fix it.
- Test shutdown while work is in progress.
- Compare a channel-based design with a mutex-based design and explain which is simpler.

**Exit check:** explain who owns shared state, how access is synchronised, how work is stopped, and how you know goroutines have exited.

**Primary reading:** [Go memory model](https://go.dev/ref/mem), [Go race detector](https://go.dev/doc/articles/race_detector), [Context package](https://pkg.go.dev/context), [Go concurrency patterns: Context](https://go.dev/blog/context).

### Stage 18 — PostgreSQL and reliable persistence

**Learn**
- Relational modelling, primary/foreign keys, constraints, indexes, and normalisation.
- SQL query fundamentals and parameterised queries.
- Go's `database/sql`, connection pools, contexts, and transactions.
- Isolation levels and common concurrency anomalies.
- Migrations, schema evolution, and rollback planning.
- Query plans and the cost of indexes.

**Do**
- Persist the task API in PostgreSQL.
- Use a maintained PostgreSQL driver; keep driver-specific code behind a small boundary.
- Use parameterised queries; never build SQL by concatenating untrusted input.
- Add migrations and integration tests.
- Implement a multi-step operation transactionally.
- Test database errors and cancellation.

**Exit check:** explain what is atomic in a transaction, what happens on rollback, and how the connection pool is configured and observed.

**Primary reading:** [Accessing relational databases in Go](https://go.dev/doc/database/), [Executing transactions](https://go.dev/doc/database/execute-transactions).

### Stage 19 — Caching and Redis

**Learn**
- Why caches exist and why they can make systems less correct.
- Cache-aside pattern, TTL, eviction, and cache stampedes.
- Invalidation strategies and stale data.
- Cache keys, serialization, and memory limits.
- Redis data structures and atomic commands.
- Why the database remains the source of truth in many cache-aside designs.

**Do**
- Add Redis caching to a read-heavy endpoint.
- Define cache key format and TTL explicitly.
- Invalidate or update cache entries after writes.
- Test cache miss, hit, expiration, Redis unavailable, and stale-value scenarios.
- Ensure the API still behaves correctly when Redis is down.

**Exit check:** describe the consistency model and failure behaviour of your cache. A cache outage must not silently corrupt durable data.

### Stage 20 — Production readiness: reliability, security, and observability

**Learn**
- Structured logs, metrics, traces, and correlation/request IDs.
- Health checks: liveness versus readiness.
- Timeouts, retries with bounded exponential backoff and jitter, circuit breakers, and bulkheads.
- Idempotency and duplicate request handling.
- Input validation, authentication/authorisation concepts, secret management, and dependency vulnerability scanning.
- Configuration, graceful shutdown, and deployment lifecycle.
- SLOs, SLIs, and error budgets at an introductory level.

**Do**
- Add structured logs and request metrics.
- Add health/readiness endpoints.
- Add request deadlines and bounded retries only where retrying is safe.
- Implement idempotency for one write operation.
- Run `govulncheck` and document findings.
- Simulate dependency outages and slow responses.

**Exit check:** for each external dependency, explain timeout, retry, fallback, and failure behaviour. Do not retry non-idempotent writes blindly.

**Primary reading:** [Go diagnostics](https://go.dev/doc/diagnostics), [Go security best practices](https://go.dev/doc/security/best-practices), [govulncheck tutorial](https://go.dev/doc/tutorial/govulncheck).

### Stage 21 — Performance engineering

**Learn**
- Benchmark design and measurement noise.
- CPU and heap profiles, allocations, garbage collection, and escape analysis.
- Contention, blocking, and goroutine profiles.
- Load testing, concurrency levels, and latency percentiles.
- Optimisation trade-offs and regression testing.

**Do**
- Benchmark a real endpoint before changing it.
- Capture CPU and heap profiles.
- Find one measured bottleneck and improve it.
- Compare before/after results under the same conditions.
- Record throughput, p50/p95/p99 latency, error rate, and resource usage.

**Exit check:** support every performance claim with reproducible measurements. Do not optimise based on intuition alone.

**Primary reading:** [Go diagnostics](https://go.dev/doc/diagnostics), [Profiling Go programs](https://go.dev/blog/pprof).

### Stage 22 — Distributed systems foundations

**Learn**
- Multiple service instances, load balancing, and statelessness.
- Partial failure, network partitions, and failure detection.
- Consistency, availability, replication, and quorum concepts.
- Message queues, at-least-once delivery, retries, deduplication, and dead-letter queues.
- Idempotency, ordering, and eventual consistency.
- Distributed locks and why they are difficult.
- CAP theorem in its precise partition-tolerance context; avoid oversimplified slogans.
- Leader election and consensus conceptually; do not implement consensus as an early project.

**Do**
- Turn one API operation into an asynchronous job.
- Persist job state and process it with a worker.
- Handle duplicate delivery safely.
- Add retry limits and a dead-letter path.
- Run multiple application instances and observe shared-state behaviour.
- Document failure scenarios and recovery steps.

**Exit check:** explain what happens when a process dies after performing a side effect but before acknowledging a message, and how your design handles duplicate work.

### Stage 23 — System design with Go

Design and implement progressively larger systems. For every design, write requirements and constraints before writing code.

Suggested sequence:
1. URL shortener — key generation, redirects, database schema, cache.
2. Rate limiter — fixed window, sliding window, token bucket; local then shared Redis-backed state.
3. Notification/job service — queue, retries, idempotency, worker pools, delivery status.
4. File metadata service — uploads, object storage boundary, metadata, access control.
5. Event ingestion service — batching, backpressure, durable writes, replay.
6. Multi-tenant API — isolation, quotas, authentication/authorisation, observability.
7. Distributed cache or coordination exercise — only after understanding consistency and failure modes.

For each system, produce:
- Functional and non-functional requirements.
- Capacity assumptions and rough estimates.
- API contracts and data model.
- Component diagram and request/data flows.
- Failure-mode analysis.
- Consistency and availability decisions.
- Security and operational considerations.
- A working Go implementation of the most important path.
- Load-test and profiling evidence.

**Exit check:** defend your design choices and state what would need to change at a different scale or reliability target.

---

## Engineering rules we will enforce throughout

These are not optional style preferences; they prevent common classes of bugs:

1. Handle returned errors. Do not ignore errors with `_` unless the reason is explicit and safe.
2. Do not use `panic` for ordinary invalid input, missing records, or expected operational failures.
3. Validate untrusted input at system boundaries.
4. Use parameterised SQL. Never concatenate user input into SQL.
5. Propagate `context.Context` through request-scoped work; set deadlines for network and database operations.
6. Close resources you acquire (response bodies, rows, files, etc.) and check relevant close/iteration errors.
7. Do not start goroutines without a clear lifetime, cancellation path, and ownership model.
8. Protect shared mutable state with a deliberate synchronisation strategy; run the race detector.
9. Bound queues, worker counts, retries, request sizes, and timeouts.
10. Do not add a framework, cache, microservice, or abstraction without a concrete need.
11. Test failure paths, not only happy paths.
12. Measure before optimising and record the environment and method.
13. Keep dependencies current, review updates, and run vulnerability checks.
14. Prefer simple, idiomatic Go over clever abstractions.

## How exercises in this repository should be written

Every exercise should include these sections:

1. **Purpose:** what concept it teaches and why it matters.
2. **Prerequisites:** exact earlier lessons needed.
3. **Concept explanation:** plain-language explanation before code.
4. **Worked example:** small, correct, runnable Go example.
5. **Task:** precise requirements and expected behaviour.
6. **Constraints:** what not to use yet (for example, no goroutines before the concurrency stage).
7. **Acceptance criteria:** observable behaviour, not vague instructions.
8. **Tests:** normal, boundary, invalid, and failure cases.
9. **Common mistakes:** explain why each mistake is wrong.
10. **Reflection:** questions that check understanding.
11. **References:** official docs first, supplementary tutorials second.

Solutions should not be placed immediately next to beginner tasks. When reviewing a solution, explain the reasoning and trade-offs, not just the final code.

## Recommended source library

Use official documentation as the authority for Go language and standard-library behaviour. Use tutorials as teaching aids, not as substitutes for the specification or package docs.

### Go and programming
- [Go Learn — curated starting point](https://go.dev/learn/)
- [Go tutorials](https://go.dev/doc/tutorial/)
- [A Tour of Go](https://go.dev/tour/)
- [Go specification](https://go.dev/ref/spec)
- [Effective Go](https://go.dev/doc/effective_go) — useful guidance, but read alongside current docs; it is not a complete modern style manual.
- [Go by Example](https://gobyexample.com/) — supplementary annotated examples.
- [Go standard library reference](https://pkg.go.dev/std)

### DSA
- [MIT 6.006 — Introduction to Algorithms (Spring 2020)](https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/) — primary structured DSA course.
- [MIT 6.006 lecture notes](https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/pages/lecture-notes/) — use alongside the lectures.
- [Go slices package](https://pkg.go.dev/slices), [container/heap](https://pkg.go.dev/container/heap), [container/list](https://pkg.go.dev/container/list) — standard-library references for comparing educational implementations with production tools.

### Backend, concurrency, and operations
- [Go database tutorials](https://go.dev/doc/database/)
- [net/http package](https://pkg.go.dev/net/http)
- [context package](https://pkg.go.dev/context)
- [Go memory model](https://go.dev/ref/mem)
- [Go race detector](https://go.dev/doc/articles/race_detector)
- [Go diagnostics](https://go.dev/doc/diagnostics)
- [Go security best practices](https://go.dev/doc/security/best-practices)
- [govulncheck tutorial](https://go.dev/doc/tutorial/govulncheck)

## Version policy

The repository's development image currently targets Go 1.27.5. This was checked against the official [Go downloads page](https://go.dev/dl/) and [Go VERSION file](https://go.dev/VERSION) on 2026-12-26. Keep the container image pinned to a specific stable patch release for reproducibility, and update it deliberately after checking official release notes and running the full test suite. Do not follow release candidates for the learning environment.

## Final goal

By the end, you should be able to:
- Write idiomatic, tested Go without relying on copied solutions.
- Choose data structures and algorithms based on constraints and complexity.
- Design and build maintainable HTTP services.
- Work safely with concurrency, PostgreSQL, Redis, and external dependencies.
- Diagnose correctness, reliability, security, and performance problems.
- Explain system design trade-offs and build a small distributed system with Go.
