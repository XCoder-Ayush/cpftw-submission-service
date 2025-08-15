# CPFTW Submission Service

A Go-based REST API service for user management with JWT authentication.

## Features

- User registration and authentication
- JWT-based authentication
- PostgreSQL database with GORM
- Rate limiting and CORS middleware
- Graceful shutdown
- Configuration management with Viper

## API Endpoints

### Public Routes

#### POST /api/v1/auth/register
Register a new user.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123",
  "first_name": "John",
  "last_name": "Doe"
}
```

**Response:**
```json
{
  "token": "jwt_token_here",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "first_name": "John",
    "last_name": "Doe"
  }
}
```

#### POST /api/v1/auth/login
Authenticate a user.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "token": "jwt_token_here",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "first_name": "John",
    "last_name": "Doe"
  }
}
```

### Protected Routes

All protected routes require the `Authorization` header with a Bearer token:
```
Authorization: Bearer <jwt_token>
```

#### GET /api/v1/profile
Get user profile.

**Response:**
```json
{
  "id": 1,
  "email": "user@example.com",
  "first_name": "John",
  "last_name": "Doe"
}
```

#### PUT /api/v1/profile
Update user profile.

**Request Body:**
```json
{
  "first_name": "Jane",
  "last_name": "Smith"
}
```

**Response:**
```json
{
  "id": 1,
  "email": "user@example.com",
  "first_name": "Jane",
  "last_name": "Smith"
}
```

## Setup

### Prerequisites

- Go 1.25 or higher
- PostgreSQL database

### Configuration

1. Copy the sample configuration:
   ```bash
   cp configs/config.yaml configs/config.yaml.local
   ```

2. Update the configuration file with your database credentials and JWT secret.

### Database Setup

1. Create a PostgreSQL database:
   ```sql
   CREATE DATABASE cpftw_submission;
   ```

2. The application will automatically create the required tables on startup.

### Running the Application

#### Quick Start with Make

1. Install dependencies:
   ```bash
   make deps
   ```

2. Build and run the application:
   ```bash
   make build-run
   ```

   Or run directly without building:
   ```bash
   make run
   ```

   For development with hot reload (requires air):
   ```bash
   make dev
   ```

#### Manual Commands

1. Install dependencies:
   ```bash
   go mod tidy
   ```

2. Build the application:
   ```bash
   go build -o bin/server cmd/server/main.go
   ```

3. Run the server:
   ```bash
   ./bin/server
   ```

   Or run directly:
   ```bash
   go run cmd/server/main.go
   ```

The server will start on `localhost:8080` by default.

#### Available Make Commands

- `make build` - Build the application
- `make run` - Run the application directly
- `make dev` - Run with hot reload (requires air)
- `make build-run` - Build and then run the binary
- `make clean` - Clean build artifacts
- `make help` - Show all available commands

## Project Structure

```
.
├── cmd/
│   └── server/
│       └── main.go          # Application entry point
├── internal/
│   ├── config/              # Configuration management
│   ├── dto/                 # Data Transfer Objects
│   ├── handlers/            # HTTP request handlers
│   ├── middleware/          # HTTP middleware
│   ├── models/              # Database models
│   ├── repository/          # Data access layer
│   └── service/             # Business logic
├── configs/                 # Configuration files
├── migrations/              # Database migrations
└── go.mod                  # Go module file
```

## Middleware

- **CORS**: Handles cross-origin requests
- **Rate Limiting**: Limits requests to 100 per minute per IP
- **Authentication**: JWT-based authentication for protected routes
- **Logging**: Request logging with Gin
- **Recovery**: Panic recovery middleware

## Security Features

- Password hashing with bcrypt
- JWT token authentication
- Rate limiting to prevent abuse
- CORS configuration
- Input validation with Gin binding
