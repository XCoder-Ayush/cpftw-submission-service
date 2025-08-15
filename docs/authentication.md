# Authentication

## 🔐 **Overview**

The CPFTW Submission Service uses JWT (JSON Web Token) for authentication. JWT tokens provide a secure way to authenticate users without storing session information on the server.

## 🎫 **JWT Token Structure**

JWT tokens consist of three parts separated by dots:

```
eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoxLCJleHAiOjE3MzQ1Njc4NzIsImlhdCI6MTczNDQ4MTQ3Mn0.signature
```

- **Header** - Algorithm and token type
- **Payload** - User data and expiration
- **Signature** - Verification signature

## 📋 **Token Claims**

Each JWT token contains the following claims:

```json
{
  "user_id": 1,
  "exp": 1734567872,
  "iat": 1734481472
}
```

| Claim | Description | Type |
|-------|-------------|------|
| `user_id` | Unique identifier for the user | uint |
| `exp` | Token expiration timestamp | int64 |
| `iat` | Token issued at timestamp | int64 |

## ⏰ **Token Expiration**

- **Default Expiration:** 24 hours from creation
- **Configurable:** Set in `configs/config.yaml` under `jwt.expire_time`
- **Automatic Cleanup:** Expired tokens are rejected automatically
- **Refresh:** Currently no refresh mechanism (user must re-login)

## 🔑 **Obtaining a Token**

### 1. User Registration
```http
POST /api/v1/auth/register
Content-Type: application/json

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
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "first_name": "John",
    "last_name": "Doe"
  }
}
```

### 2. User Login
```http
POST /api/v1/auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "first_name": "John",
    "last_name": "Doe"
  }
}
```

## 🚀 **Using the Token**

Include the JWT token in the `Authorization` header for all protected endpoints:

```http
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

### Example Protected Request
```http
GET /api/v1/profile
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
Content-Type: application/json
```

## 🛡️ **Security Features**

### Password Security
- **Hashing:** Passwords are hashed using bcrypt with cost factor 12
- **Salt:** Automatic salt generation for each password
- **Verification:** Secure comparison using constant-time algorithms

### Token Security
- **Algorithm:** HMAC-SHA256 (HS256)
- **Secret:** Configurable secret key (change in production)
- **Expiration:** Automatic expiration prevents indefinite access
- **Validation:** Server-side validation of all token claims

### Rate Limiting
- **Limit:** 100 requests per minute per IP
- **Protection:** Prevents brute force attacks
- **Window:** Rolling 1-minute window

## ⚠️ **Security Best Practices**

### For Developers
1. **Change Default Secret:** Always change the JWT secret in production
2. **HTTPS Only:** Use HTTPS in production environments
3. **Secret Rotation:** Regularly rotate JWT secrets
4. **Environment Variables:** Store secrets in environment variables

### For Users
1. **Secure Storage:** Store tokens securely (not in localStorage for web apps)
2. **Token Expiration:** Be aware of 24-hour expiration
3. **Logout:** Clear tokens on logout
4. **HTTPS:** Only use the API over HTTPS connections

## 🔍 **Token Validation Process**

When a protected endpoint is accessed:

1. **Header Extraction:** Extract `Authorization` header
2. **Format Validation:** Verify `Bearer ` prefix
3. **Token Parsing:** Parse JWT token
4. **Algorithm Verification:** Ensure HS256 algorithm
5. **Signature Validation:** Verify token signature
6. **Expiration Check:** Validate token hasn't expired
7. **User ID Extraction:** Extract user_id from claims
8. **Context Setting:** Set user_id in request context

## 🚫 **Common Authentication Errors**

| Status Code | Error Message | Description |
|-------------|---------------|-------------|
| `401` | `authorization header required` | Missing Authorization header |
| `401` | `invalid authorization header format` | Incorrect header format |
| `401` | `invalid token` | Token parsing failed |
| `401` | `invalid token claims` | Token payload is malformed |
| `401` | `user ID not found in token` | Missing user_id claim |
| `401` | `invalid user ID format` | user_id is not a valid number |

## 🔄 **Token Lifecycle**

```
User Action          → Token State
─────────────────────────────────
Register/Login      → Token Created
Use Protected API   → Token Validated
24 Hours Pass      → Token Expired
Expired Token      → 401 Unauthorized
```

## 📱 **Client Implementation Examples**

### JavaScript (Browser)
```javascript
// Store token after login
localStorage.setItem('authToken', response.token);

// Use token for requests
const token = localStorage.getItem('authToken');
fetch('/api/v1/profile', {
  headers: {
    'Authorization': `Bearer ${token}`,
    'Content-Type': 'application/json'
  }
});
```

### cURL
```bash
# Login and get token
TOKEN=$(curl -s -X POST http://localhost:8080/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"user@example.com","password":"password123"}' \
  | jq -r '.token')

# Use token for protected request
curl -X GET http://localhost:8080/api/v1/profile \
  -H "Authorization: Bearer $TOKEN"
```

### Postman
1. **Login/Register** to get token
2. **Set Environment Variable:** `token` = response token
3. **Use in Headers:** `Authorization: Bearer {{token}}`

## 🔧 **Configuration**

JWT settings in `configs/config.yaml`:

```yaml
jwt:
  secret: "your-secret-key-here-change-in-production"
  expire_time: 24  # hours
```

## 📖 **Next Steps**

- Read [User Management](./user-management.md) for endpoint details
- Check [Error Handling](./error-handling.md) for troubleshooting
- Download [Postman Collection](./postman-collection.md) for testing
