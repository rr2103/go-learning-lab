# Run these targets inside the development container:
# podman compose exec go-dev make check

.PHONY: test fmt vet check

test:
	go test ./...

fmt:
	gofmt -w .

vet:
	go vet ./...

check: fmt vet test
