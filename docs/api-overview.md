# API Overview

## 🌐 **Base Information**

- **Base URL:** `http://localhost:8080`
- **API Version:** `v1`
- **Full Base URL:** `http://localhost:8080/api/v1`
- **Content Type:** `application/json`
- **Character Encoding:** UTF-8

## 📡 **HTTP Methods**

The API uses standard HTTP methods:

- **GET** - Retrieve data
- **POST** - Create new resources
- **PUT** - Update existing resources
- **DELETE** - Remove resources (not currently implemented)

## 🔐 **Authentication**

- **Type:** JWT (JSON Web Token)
- **Header:** `Authorization: Bearer <token>`
- **Token Expiration:** 24 hours (configurable)
- **Public Endpoints:** Registration, Login, Health Check
- **Protected Endpoints:** Profile management

## 📊 **Response Format**

All API responses follow a consistent JSON format:

### Success Response
```json
{
  "id": 1,
  "email": "user@example.com",
  "first_name": "John",
  "last_name": "Doe"
}
```

### Error Response
```json
{
  "error": "Error message description"
}
```

### Authentication Response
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

## 🚦 **HTTP Status Codes**

| Status Code | Description |
|-------------|-------------|
| `200` | OK - Request successful |
| `201` | Created - Resource created successfully |
| `400` | Bad Request - Invalid input data |
| `401` | Unauthorized - Authentication required |
| `404` | Not Found - Resource not found |
| `429` | Too Many Requests - Rate limit exceeded |
| `500` | Internal Server Error - Server error |

## 📝 **Request Headers**

### Common Headers
```
Content-Type: application/json
Accept: application/json
```

### Authentication Header
```
Authorization: Bearer <jwt_token>
```

## 🔄 **Rate Limiting**

- **Limit:** 100 requests per minute per IP address
- **Window:** 1 minute rolling window
- **Headers:** Rate limit information included in response headers
- **Exceeded Response:** HTTP 429 with error message

## 🌍 **CORS Support**

Cross-Origin Resource Sharing is enabled:
- **Allowed Origins:** All origins (`*`)
- **Allowed Methods:** GET, POST, PUT, DELETE, OPTIONS
- **Allowed Headers:** Content-Type, Authorization, etc.
- **Credentials:** Supported

## 📋 **Data Validation**

All input data is validated using Gin binding:
- **Required Fields:** Marked with `binding:"required"`
- **Email Validation:** Automatic email format validation
- **Password Length:** Minimum 6 characters
- **String Length:** Appropriate length constraints

## 🗄️ **Database**

- **Type:** PostgreSQL
- **ORM:** GORM (Go Object Relational Mapper)
- **Auto-migration:** Tables created automatically on startup
- **Connection Pool:** Managed by GORM

## 🔧 **Configuration**

Configuration is managed via `configs/config.yaml`:

```yaml
server:
  host: "localhost"
  port: "8080"
  mode: "debug"
  read_timeout: 30
  write_timeout: 30

database:
  host: "localhost"
  port: 5432
  user: "postgres"
  password: "password"
  db_name: "cpftw_submission"
  ssl_mode: "disable"

jwt:
  secret: "your-secret-key-here-change-in-production"
  expire_time: 24
```

## 📚 **API Versioning**

- **Current Version:** `v1`
- **Versioning Strategy:** URL path versioning (`/api/v1/`)
- **Backward Compatibility:** Maintained within major versions
- **Deprecation Policy:** 6 months notice for breaking changes

## 🚀 **Getting Started**

1. **Start the server:** `go run cmd/server/main.go`
2. **Verify health:** `GET /health`
3. **Register user:** `POST /api/v1/auth/register`
4. **Login:** `POST /api/v1/auth/login`
5. **Use token:** Include in `Authorization` header for protected routes

## 📖 **Next Steps**

- Read [Authentication](./authentication.md) for JWT details
- Check [User Management](./user-management.md) for endpoint specifics
- Download [Postman Collection](./postman-collection.md) for testing
