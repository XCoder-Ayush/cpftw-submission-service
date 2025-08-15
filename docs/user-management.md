# User Management

## 👥 **Overview**

The User Management API provides endpoints for user registration, authentication, and profile management. All endpoints use JSON for request and response data.

## 🔗 **Endpoints Summary**

| Method | Endpoint | Description | Authentication | Status Code |
|--------|----------|-------------|----------------|-------------|
| `POST` | `/api/v1/auth/register` | Create new user account | None | 201 |
| `POST` | `/api/v1/auth/login` | Authenticate existing user | None | 200 |
| `GET` | `/api/v1/profile` | Retrieve user profile | Required | 200 |
| `PUT` | `/api/v1/profile` | Update user profile | Required | 200 |

## 📝 **Data Models**

### User Model
```json
{
  "id": 1,
  "email": "user@example.com",
  "password": "hashed_password",
  "first_name": "John",
  "last_name": "Doe",
  "created_at": "2024-01-15T10:30:00Z",
  "updated_at": "2024-01-15T10:30:00Z"
}
```

### User Profile Response
```json
{
  "id": 1,
  "email": "user@example.com",
  "first_name": "John",
  "last_name": "Doe"
}
```

## 🆕 **User Registration**

### Endpoint
```http
POST /api/v1/auth/register
```

### Description
Creates a new user account and returns an authentication token.

### Headers
```
Content-Type: application/json
```

### Request Body
```json
{
  "email": "user@example.com",
  "password": "password123",
  "first_name": "John",
  "last_name": "Doe"
}
```

### Field Validation

| Field | Type | Required | Validation Rules |
|-------|------|----------|------------------|
| `email` | string | Yes | Valid email format, unique |
| `password` | string | Yes | Minimum 6 characters |
| `first_name` | string | Yes | Non-empty string |
| `last_name` | string | Yes | Non-empty string |

### Success Response (201 Created)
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

### Error Responses

#### 400 Bad Request - Validation Error
```json
{
  "error": "Key: 'UserRegisterRequest.Email' Error:Field validation for 'Email' failed on the 'email' tag"
}
```

#### 400 Bad Request - User Already Exists
```json
{
  "error": "user already exists"
}
```

### Business Logic
1. **Email Uniqueness Check:** Verifies email is not already registered
2. **Password Hashing:** Uses bcrypt with cost factor 12
3. **User Creation:** Stores user in database
4. **Token Generation:** Creates JWT token with 24-hour expiration
5. **Response:** Returns token and user profile

---

## 🔐 **User Login**

### Endpoint
```http
POST /api/v1/auth/login
```

### Description
Authenticates an existing user and returns an authentication token.

### Headers
```
Content-Type: application/json
```

### Request Body
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

### Field Validation

| Field | Type | Required | Validation Rules |
|-------|------|----------|------------------|
| `email` | string | Yes | Valid email format |
| `password` | string | Yes | Non-empty string |

### Success Response (200 OK)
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

### Error Responses

#### 400 Bad Request - Validation Error
```json
{
  "error": "Key: 'UserLoginRequest.Email' Error:Field validation for 'Email' failed on the 'email' tag"
}
```

#### 401 Unauthorized - Invalid Credentials
```json
{
  "error": "invalid credentials"
}
```

### Business Logic
1. **User Lookup:** Finds user by email address
2. **Password Verification:** Compares password hash using bcrypt
3. **Token Generation:** Creates JWT token with 24-hour expiration
4. **Response:** Returns token and user profile

---

## 👤 **Get User Profile**

### Endpoint
```http
GET /api/v1/profile
```

### Description
Retrieves the authenticated user's profile information.

### Headers
```
Authorization: Bearer <jwt_token>
Content-Type: application/json
```

### Request Body
None (GET request)

### Success Response (200 OK)
```json
{
  "id": 1,
  "email": "user@example.com",
  "first_name": "John",
  "last_name": "Doe"
}
```

### Error Responses

#### 401 Unauthorized - Missing Token
```json
{
  "error": "authorization header required"
}
```

#### 401 Unauthorized - Invalid Token
```json
{
  "error": "invalid token"
}
```

#### 404 Not Found - User Not Found
```json
{
  "error": "record not found"
}
```

### Business Logic
1. **Token Validation:** Verifies JWT token and extracts user_id
2. **User Lookup:** Retrieves user from database by ID
3. **Profile Response:** Returns user profile (excluding password)

---

## ✏️ **Update User Profile**

### Endpoint
```http
PUT /api/v1/profile
```

### Description
Updates the authenticated user's profile information.

### Headers
```
Authorization: Bearer <jwt_token>
Content-Type: application/json
```

### Request Body
```json
{
  "first_name": "Jane",
  "last_name": "Smith"
}
```

### Field Validation

| Field | Type | Required | Validation Rules |
|-------|------|----------|------------------|
| `first_name` | string | Yes | Non-empty string |
| `last_name` | string | Yes | Non-empty string |

### Success Response (200 OK)
```json
{
  "id": 1,
  "email": "user@example.com",
  "first_name": "Jane",
  "last_name": "Smith"
}
```

### Error Responses

#### 400 Bad Request - Validation Error
```json
{
  "error": "Key: 'UserUpdateRequest.FirstName' Error:Field validation for 'FirstName' failed on the 'required' tag"
}
```

#### 401 Unauthorized - Missing Token
```json
{
  "error": "authorization header required"
}
```

#### 500 Internal Server Error - Update Failed
```json
{
  "error": "database error occurred"
}
```

### Business Logic
1. **Token Validation:** Verifies JWT token and extracts user_id
2. **User Lookup:** Retrieves user from database by ID
3. **Field Update:** Updates first_name and last_name fields
4. **Database Save:** Persists changes to database
5. **Profile Response:** Returns updated user profile

---

## 🔍 **Data Validation Details**

### Email Validation
- **Format:** Must be valid email format (RFC 5322)
- **Uniqueness:** Must be unique across all users
- **Case Insensitive:** Email addresses are case-insensitive

### Password Validation
- **Length:** Minimum 6 characters
- **Storage:** Never stored in plain text
- **Hashing:** Uses bcrypt with cost factor 12

### Name Validation
- **Required:** Both first_name and last_name are required
- **Length:** No maximum length restriction
- **Content:** Must be non-empty strings

## 📊 **Response Headers**

All responses include standard HTTP headers:

```
Content-Type: application/json
Content-Length: <length>
Date: <timestamp>
```

## 🔄 **Rate Limiting**

- **Limit:** 100 requests per minute per IP address
- **Window:** Rolling 1-minute window
- **Headers:** Rate limit information included in response headers
- **Exceeded Response:** HTTP 429 with error message

## 🛡️ **Security Considerations**

### Password Security
- **Hashing:** Passwords are hashed using bcrypt
- **Salt:** Automatic salt generation for each password
- **Verification:** Secure comparison using constant-time algorithms

### Data Protection
- **Password Exclusion:** Passwords are never returned in responses
- **Input Sanitization:** All input is validated and sanitized
- **SQL Injection:** Protected by GORM ORM

## 📱 **Client Examples**

### JavaScript (Fetch API)
```javascript
// Register user
const registerResponse = await fetch('/api/v1/auth/register', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({
    email: 'user@example.com',
    password: 'password123',
    first_name: 'John',
    last_name: 'Doe'
  })
});

const { token, user } = await registerResponse.json();

// Get profile
const profileResponse = await fetch('/api/v1/profile', {
  headers: {
    'Authorization': `Bearer ${token}`,
    'Content-Type': 'application/json'
  }
});

const profile = await profileResponse.json();
```

### cURL
```bash
# Register
curl -X POST http://localhost:8080/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "password123",
    "first_name": "John",
    "last_name": "Doe"
  }'

# Login
curl -X POST http://localhost:8080/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "password123"
  }'

# Get profile
curl -X GET http://localhost:8080/api/v1/profile \
  -H "Authorization: Bearer <token>"
```

## 📖 **Next Steps**

- Read [Authentication](./authentication.md) for JWT details
- Check [Error Handling](./error-handling.md) for troubleshooting
- Download [Postman Collection](./postman-collection.md) for testing
