.PHONY: build run test clean docker-build docker-run

# Build the application
build:
	@echo "Building CPFTW Submission Service..."
	go build -o bin/server cmd/server/main.go
	@echo "Build complete! Binary available at bin/server"

# Run the application
run:
	@echo "Starting CPFTW Submission Service..."
	go run cmd/server/main.go

# Run with hot reload (requires air: go install github.com/cosmtrek/air@latest)
dev:
	@echo "Starting CPFTW Submission Service in development mode..."
	air

# Build and run
build-run: build
	@echo "Running built binary..."
	./bin/server

# Test the application
test:
	go test -v ./...

# Clean build artifacts
clean:
	@echo "Cleaning build artifacts..."
	rm -rf bin/
	@echo "Clean complete!"

# Docker commands
docker-build:
	@echo "Building Docker image..."
	docker build -t cpftw-submission-service .

docker-run:
	@echo "Starting services with Docker Compose..."
	docker-compose up -d

docker-stop:
	@echo "Stopping Docker services..."
	docker-compose down

# Linting
lint:
	@echo "Running linter..."
	golangci-lint run

# Database migrations
migrate-up:
	@echo "Running database migrations..."
	migrate -path migrations -database "postgresql://postgres:password@localhost:5432/cpftw_submission?sslmode=disable" up

migrate-down:
	@echo "Rolling back database migrations..."
	migrate -path migrations -database "postgresql://postgres:password@localhost:5432/cpftw_submission?sslmode=disable" down

# Dependencies
deps:
	@echo "Installing dependencies..."
	go mod tidy
	go mod download

# Help
help:
	@echo "Available commands:"
	@echo "  build       - Build the application"
	@echo "  run         - Run the application directly"
	@echo "  dev         - Run with hot reload (requires air)"
	@echo "  build-run   - Build and then run the binary"
	@echo "  test        - Run tests"
	@echo "  clean       - Clean build artifacts"
	@echo "  docker-build- Build Docker image"
	@echo "  docker-run  - Start with Docker Compose"
	@echo "  docker-stop - Stop Docker services"
	@echo "  lint        - Run linter"
	@echo "  migrate-up  - Run database migrations"
	@echo "  migrate-down- Rollback database migrations"
	@echo "  deps        - Install dependencies"
	@echo "  help        - Show this help message"