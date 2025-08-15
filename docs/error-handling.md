# Error Handling

## 🚨 **Overview**

This document provides comprehensive information about error handling in the CPFTW Submission Service API. All errors follow a consistent JSON format and include appropriate HTTP status codes.

## 📊 **Error Response Format**

All error responses follow this consistent structure:

```json
{
  "error": "Error message description"
}
```

## 🚦 **HTTP Status Codes**

| Status Code | Category | Description |
|-------------|----------|-------------|
| `200` | Success | Request completed successfully |
| `201` | Success | Resource created successfully |
| `400` | Client Error | Bad request - invalid input data |
| `401` | Client Error | Unauthorized - authentication required |
| `404` | Client Error | Not found - resource doesn't exist |
| `429` | Client Error | Too many requests - rate limit exceeded |
| `500` | Server Error | Internal server error |

## 🔐 **Authentication Errors (401)**

### Missing Authorization Header
```http
HTTP/1.1 401 Unauthorized
Content-Type: application/json

{
  "error": "authorization header required"
}
```

**Cause:** Request to protected endpoint without Authorization header

**Solution:** Include `Authorization: Bearer <token>` header

---

### Invalid Authorization Header Format
```http
HTTP/1.1 401 Unauthorized
Content-Type: application/json

{
  "error": "invalid authorization header format"
}
```

**Cause:** Authorization header doesn't start with "Bearer "

**Solution:** Use correct format: `Authorization: Bearer <token>`

---

### Invalid Token
```http
HTTP/1.1 401 Unauthorized
Content-Type: application/json

{
  "error": "invalid token"
}
```

**Cause:** JWT token is malformed or corrupted

**Solution:** 
- Verify token format
- Check if token was copied correctly
- Obtain a new token by re-authenticating

---

### Invalid Token Claims
```http
HTTP/1.1 401 Unauthorized
Content-Type: application/json

{
  "error": "invalid token claims"
}
```

**Cause:** JWT payload is malformed or missing required fields

**Solution:** Obtain a new token by re-authenticating

---

### User ID Not Found in Token
```http
HTTP/1.1 401 Unauthorized
Content-Type: application/json

{
  "error": "user ID not found in token"
}
```

**Cause:** JWT token missing user_id claim

**Solution:** Obtain a new token by re-authenticating

---

### Invalid User ID Format
```http
HTTP/1.1 401 Unauthorized
Content-Type: application/json

{
  "error": "invalid user ID format"
}
```

**Cause:** user_id in token is not a valid number

**Solution:** Obtain a new token by re-authenticating

---

### Expired Token
```http
HTTP/1.1 401 Unauthorized
Content-Type: application/json

{
  "error": "invalid token"
}
```

**Cause:** JWT token has expired (default: 24 hours)

**Solution:** Re-authenticate to get a new token

## 📝 **Validation Errors (400)**

### User Registration Validation
```http
HTTP/1.1 400 Bad Request
Content-Type: application/json

{
  "error": "Key: 'UserRegisterRequest.Email' Error:Field validation for 'Email' failed on the 'email' tag"
}
```

**Common Causes:**
- Invalid email format
- Missing required fields
- Password too short (< 6 characters)

**Solutions:**
- Use valid email format (e.g., `user@example.com`)
- Include all required fields: `email`, `password`, `first_name`, `last_name`
- Ensure password is at least 6 characters

---

### User Login Validation
```http
HTTP/1.1 400 Bad Request
Content-Type: application/json

{
  "error": "Key: 'UserLoginRequest.Email' Error:Field validation for 'Email' failed on the 'email' tag"
}
```

**Common Causes:**
- Invalid email format
- Missing email or password

**Solutions:**
- Use valid email format
- Include both email and password fields

---

### Profile Update Validation
```http
HTTP/1.1 400 Bad Request
Content-Type: application/json

{
  "error": "Key: 'UserUpdateRequest.FirstName' Error:Field validation for 'FirstName' failed on the 'required' tag"
}
```

**Common Causes:**
- Missing required fields
- Empty string values

**Solutions:**
- Include both `first_name` and `last_name`
- Ensure values are non-empty strings

---

### User Already Exists
```http
HTTP/1.1 400 Bad Request
Content-Type: application/json

{
  "error": "user already exists"
}
```

**Cause:** Attempting to register with an email that's already registered

**Solution:** 
- Use a different email address
- Login with existing account instead

---

### Invalid Credentials
```http
HTTP/1.1 401 Unauthorized
Content-Type: application/json

{
  "error": "invalid credentials"
}
```

**Cause:** Incorrect email or password during login

**Solution:**
- Verify email address is correct
- Check password spelling and case
- Ensure account exists

## 🔍 **Not Found Errors (404)**

### User Not Found
```http
HTTP/1.1 404 Not Found
Content-Type: application/json

{
  "error": "record not found"
}
```

**Cause:** User ID from token doesn't exist in database

**Possible Reasons:**
- User was deleted from database
- Database corruption
- Token contains invalid user ID

**Solution:** Re-authenticate to get a valid token

## ⚡ **Rate Limiting Errors (429)**

### Too Many Requests
```http
HTTP/1.1 429 Too Many Requests
Content-Type: application/json

{
  "error": "rate limit exceeded"
}
```

**Cause:** Exceeded rate limit of 100 requests per minute per IP

**Solution:**
- Wait for rate limit window to reset
- Reduce request frequency
- Implement client-side rate limiting

## 🚫 **Server Errors (500)**

### Internal Server Error
```http
HTTP/1.1 500 Internal Server Error
Content-Type: application/json

{
  "error": "database error occurred"
}
```

**Cause:** Database connection or query failure

**Possible Reasons:**
- Database server down
- Connection timeout
- Query execution error
- Database schema mismatch

**Solution:**
- Check database server status
- Verify database connection settings
- Check server logs for detailed error information

## 🔧 **Troubleshooting Guide**

### Common Issues and Solutions

#### 1. "authorization header required"
**Problem:** Getting 401 when calling protected endpoints

**Check:**
- Is the Authorization header present?
- Does it start with "Bearer "?
- Is there a space after "Bearer"?

**Solution:**
```http
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

---

#### 2. "invalid token"
**Problem:** Getting 401 with valid-looking token

**Check:**
- Is the token complete (not truncated)?
- Has the token expired?
- Was the token copied correctly?

**Solution:**
- Re-authenticate to get a new token
- Check token expiration time
- Verify token format

---

#### 3. "user already exists"
**Problem:** Can't register with email

**Check:**
- Is the email already registered?
- Are you using the correct endpoint?

**Solution:**
- Use a different email address
- Login instead of register
- Check if you have an existing account

---

#### 4. "rate limit exceeded"
**Problem:** Getting 429 errors

**Check:**
- How many requests have you made recently?
- Are you making requests from the same IP?

**Solution:**
- Wait 1 minute before making more requests
- Implement exponential backoff
- Reduce request frequency

---

#### 5. "database error occurred"
**Problem:** Getting 500 errors

**Check:**
- Is PostgreSQL running?
- Are database credentials correct?
- Is the database accessible?

**Solution:**
- Start PostgreSQL service
- Verify database connection settings
- Check server logs for details

## 📱 **Client-Side Error Handling**

### JavaScript Example
```javascript
async function makeRequest(url, options = {}) {
  try {
    const response = await fetch(url, options);
    
    if (!response.ok) {
      const errorData = await response.json();
      throw new Error(errorData.error);
    }
    
    return await response.json();
  } catch (error) {
    if (error.message === 'authorization header required') {
      // Redirect to login
      window.location.href = '/login';
    } else if (error.message === 'invalid token') {
      // Clear token and redirect to login
      localStorage.removeItem('authToken');
      window.location.href = '/login';
    } else if (error.message === 'rate limit exceeded') {
      // Show rate limit message
      alert('Too many requests. Please wait a moment.');
    } else {
      // Show generic error
      alert(`Error: ${error.message}`);
    }
    throw error;
  }
}
```

### cURL Error Handling
```bash
# Check response status and handle errors
response=$(curl -s -w "%{http_code}" -X POST http://localhost:8080/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"user@example.com","password":"password123"}')

http_code="${response: -3}"
body="${response%???}"

if [ "$http_code" = "200" ]; then
  echo "Login successful: $body"
elif [ "$http_code" = "401" ]; then
  echo "Authentication failed: $body"
elif [ "$http_code" = "400" ]; then
  echo "Bad request: $body"
else
  echo "Unexpected error ($http_code): $body"
fi
```

## 📊 **Error Monitoring**

### Recommended Monitoring
- **HTTP Status Codes:** Track 4xx and 5xx responses
- **Rate Limiting:** Monitor 429 responses
- **Authentication Failures:** Track 401 responses
- **Server Errors:** Monitor 500 responses

### Logging
All errors are logged server-side with:
- Timestamp
- Request details
- Error message
- Stack trace (for 5xx errors)

## 📖 **Next Steps**

- Read [User Management](./user-management.md) for endpoint details
- Check [Authentication](./authentication.md) for JWT information
- Download [Postman Collection](./postman-collection.md) for testing
