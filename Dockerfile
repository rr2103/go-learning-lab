# All Go development tools live in this Linux container, not on the macOS host.
# Use the official Go image for native ARM64 builds on Apple Silicon.
FROM docker.io/library/golang:1.25-bookworm

WORKDIR /workspace

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash-completion ca-certificates curl git make procps \
    && rm -rf /var/lib/apt/lists/*

# Install common Go editor/debugger tools. Pin versions later for reproducible upgrades.
RUN go install golang.org/x/tools/gopls@latest \
    && go install github.com/go-delve/delve/cmd/dlv@latest

ENV PATH="/go/bin:${PATH}"
CMD ["sleep", "infinity"]
