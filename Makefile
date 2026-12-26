.PHONY: up down shell test fmt vet check

up:
	podman compose up -d --build

down:
	podman compose down

shell:
	podman compose exec go-dev bash

test:
	podman compose exec go-dev go test ./...

fmt:
	podman compose exec go-dev gofmt -w .

vet:
	podman compose exec go-dev go vet ./...

check: fmt vet test
