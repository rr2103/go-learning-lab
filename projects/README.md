# Project sequence

Build these in order. Give each project its own directory and README containing requirements, design decisions, tests, and lessons learned.

1. **CLI task tracker:** command-line flags, files, JSON, validation, and errors.
2. **REST API:** net/http, routing, JSON, validation, middleware, and graceful shutdown.
3. **Concurrent worker pool:** goroutines, channels, cancellation, backpressure, and race testing.
4. **Persistent service:** PostgreSQL, SQL, migrations, transactions, and connection pooling.
5. **Cache layer:** Redis, TTL, invalidation, cache stampede prevention, and consistency trade-offs.
6. **Job processing service:** retries, idempotency, dead-letter handling, and observability.
7. **In-memory cache:** concurrency safety, eviction policies, benchmarks, and profiling.

Do not skip the tests or design notes. The goal is to understand why a design works, not only to make a demo run.
