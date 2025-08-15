# CPFTW Submission Service API Documentation

Welcome to the CPFTW Submission Service API documentation. This service provides user management functionality with JWT authentication.

## 📚 **Documentation Index**

- [API Overview](./api-overview.md) - General API information and setup
- [Authentication](./authentication.md) - JWT authentication details
- [User Management](./user-management.md) - User registration, login, and profile management
- [Error Handling](./error-handling.md) - Common error codes and responses
- [Postman Collection](./postman-collection.md) - Ready-to-use Postman collection

## 🚀 **Quick Start**

1. **Start the server:** `go run cmd/server/main.go`
2. **Base URL:** `http://localhost:8080`
3. **API Version:** `v1`
4. **Authentication:** JWT Bearer tokens

## 🔗 **API Endpoints**

| Method | Endpoint | Description | Authentication |
|--------|----------|-------------|----------------|
| `GET` | `/health` | Health check | None |
| `POST` | `/api/v1/auth/register` | User registration | None |
| `POST` | `/api/v1/auth/login` | User authentication | None |
| `GET` | `/api/v1/profile` | Get user profile | Required |
| `PUT` | `/api/v1/profile` | Update user profile | Required |

## 📋 **Prerequisites**

- Go 1.25 or higher
- PostgreSQL database
- Server running on port 8080

## 🔧 **Configuration**

The service uses configuration from `configs/config.yaml`:
- Database connection settings
- JWT secret and expiration
- Server host and port

## 📖 **Getting Started**

1. Read the [API Overview](./api-overview.md) for general information
2. Check [Authentication](./authentication.md) for JWT details
3. Use [User Management](./user-management.md) for endpoint specifics
4. Download the [Postman Collection](./postman-collection.md) for testing

## 🆘 **Support**

For issues or questions:
- Check the [Error Handling](./error-handling.md) guide
- Review the main [README.md](../README.md) in the project root
- Ensure your database is running and accessible
