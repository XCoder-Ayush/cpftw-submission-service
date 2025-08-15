# Postman Collection

## 📥 **Download Postman Collection**

You can import this collection directly into Postman to test all API endpoints.

## 🚀 **Quick Setup**

### 1. Import Collection
1. Open Postman
2. Click "Import" button
3. Copy and paste the collection JSON below
4. Click "Import"

### 2. Set Up Environment
1. Create a new environment in Postman
2. Add the variables listed below
3. Select the environment before testing

## 🔧 **Environment Variables**

Create a new environment with these variables:

| Variable Name | Initial Value | Current Value | Description |
|---------------|---------------|---------------|-------------|
| `base_url` | `http://localhost:8080` | `http://localhost:8080` | Base URL for the API |
| `token` | `` | `` | JWT authentication token |

## 📋 **Collection Structure**

```
CPFTW Submission Service
├── Health Check
├── Authentication
│   ├── User Registration
│   └── User Login
└── User Profile
    ├── Get Profile
    └── Update Profile
```

## 📥 **Complete Collection JSON**

```json
{
  "info": {
    "name": "CPFTW Submission Service",
    "description": "Complete API collection for CPFTW Submission Service with user management and JWT authentication",
    "schema": "https://schema.getpostman.com/json/collection/v2.1.0/collection.json"
  },
  "variable": [
    {
      "key": "base_url",
      "value": "http://localhost:8080",
      "type": "string"
    }
  ],
  "auth": {
    "type": "bearer",
    "bearer": [
      {
        "key": "token",
        "value": "{{token}}",
        "type": "string"
      }
    ]
  },
  "item": [
    {
      "name": "Health Check",
      "request": {
        "method": "GET",
        "header": [],
        "url": {
          "raw": "{{base_url}}/health",
          "host": ["{{base_url}}"],
          "path": ["health"]
        },
        "description": "Check if the service is running and healthy"
      },
      "response": []
    },
    {
      "name": "Authentication",
      "item": [
        {
          "name": "User Registration",
          "event": [
            {
              "listen": "test",
              "script": {
                "exec": [
                  "if (pm.response.code === 201) {",
                  "    const response = pm.response.json();",
                  "    pm.environment.set('token', response.token);",
                  "    console.log('Token saved:', response.token);",
                  "}"
                ],
                "type": "text/javascript"
              }
            }
          ],
          "request": {
            "method": "POST",
            "header": [
              {
                "key": "Content-Type",
                "value": "application/json"
              }
            ],
            "body": {
              "mode": "raw",
              "raw": "{\n  \"email\": \"test@example.com\",\n  \"password\": \"password123\",\n  \"first_name\": \"John\",\n  \"last_name\": \"Doe\"\n}"
            },
            "url": {
              "raw": "{{base_url}}/api/v1/auth/register",
              "host": ["{{base_url}}"],
              "path": ["api", "v1", "auth", "register"]
            },
            "description": "Register a new user account and receive authentication token"
          },
          "response": []
        },
        {
          "name": "User Login",
          "event": [
            {
              "listen": "test",
              "script": {
                "exec": [
                  "if (pm.response.code === 200) {",
                  "    const response = pm.response.json();",
                  "    pm.environment.set('token', response.token);",
                  "    console.log('Token saved:', response.token);",
                  "}"
                ],
                "type": "text/javascript"
              }
            }
          ],
          "request": {
            "method": "POST",
            "header": [
              {
                "key": "Content-Type",
                "value": "application/json"
              }
            ],
            "body": {
              "mode": "raw",
              "raw": "{\n  \"email\": \"test@example.com\",\n  \"password\": \"password123\"\n}"
            },
            "url": {
              "raw": "{{base_url}}/api/v1/auth/login",
              "host": ["{{base_url}}"],
              "path": ["api", "v1", "auth", "login"]
            },
            "description": "Authenticate existing user and receive authentication token"
          },
          "response": []
        }
      ],
      "description": "Authentication endpoints for user registration and login"
    },
    {
      "name": "User Profile",
      "item": [
        {
          "name": "Get Profile",
          "request": {
            "method": "GET",
            "header": [
              {
                "key": "Authorization",
                "value": "Bearer {{token}}",
                "type": "text"
              }
            ],
            "url": {
              "raw": "{{base_url}}/api/v1/profile",
              "host": ["{{base_url}}"],
              "path": ["api", "v1", "profile"]
            },
            "description": "Retrieve authenticated user's profile information"
          },
          "response": []
        },
        {
          "name": "Update Profile",
          "request": {
            "method": "PUT",
            "header": [
              {
                "key": "Authorization",
                "value": "Bearer {{token}}",
                "type": "text"
              },
              {
                "key": "Content-Type",
                "value": "application/json"
              }
            ],
            "body": {
              "mode": "raw",
              "raw": "{\n  \"first_name\": \"Jane\",\n  \"last_name\": \"Smith\"\n}"
            },
            "url": {
              "raw": "{{base_url}}/api/v1/profile",
              "host": ["{{base_url}}"],
              "path": ["api", "v1", "profile"]
            },
            "description": "Update authenticated user's profile information"
          },
          "response": []
        }
      ],
      "description": "User profile management endpoints (requires authentication)"
    }
  ]
}
```

## 🧪 **Testing Flow**

### Step 1: Health Check
1. **Request:** `GET /health`
2. **Expected:** 200 OK with `{"status": "ok"}`
3. **Purpose:** Verify service is running

### Step 2: User Registration
1. **Request:** `POST /api/v1/auth/register`
2. **Body:** Update with your test data
3. **Expected:** 201 Created with token and user data
4. **Result:** Token automatically saved to environment

### Step 3: User Login (Alternative)
1. **Request:** `POST /api/v1/auth/login`
2. **Body:** Use registered email/password
3. **Expected:** 200 OK with token and user data
4. **Result:** Token automatically saved to environment

### Step 4: Get Profile
1. **Request:** `GET /api/v1/profile`
2. **Headers:** Authorization automatically included
3. **Expected:** 200 OK with user profile
4. **Purpose:** Test protected endpoint with token

### Step 5: Update Profile
1. **Request:** `PUT /api/v1/profile`
2. **Body:** Update with new name values
3. **Expected:** 200 OK with updated profile
4. **Purpose:** Test profile update functionality

## 🔄 **Pre-request Scripts**

### For Registration/Login (Auto-save Token)
```javascript
// This script automatically saves the JWT token to environment variables
if (pm.response.code === 201 || pm.response.code === 200) {
    const response = pm.response.json();
    pm.environment.set('token', response.token);
    console.log('Token saved:', response.token);
}
```

## 📝 **Request Examples**

### User Registration
```http
POST {{base_url}}/api/v1/auth/register
Content-Type: application/json

{
  "email": "test@example.com",
  "password": "password123",
  "first_name": "John",
  "last_name": "Doe"
}
```

### User Login
```http
POST {{base_url}}/api/v1/auth/login
Content-Type: application/json

{
  "email": "test@example.com",
  "password": "password123"
}
```

### Get Profile (Protected)
```http
GET {{base_url}}/api/v1/profile
Authorization: Bearer {{token}}
```

### Update Profile (Protected)
```http
PUT {{base_url}}/api/v1/profile
Authorization: Bearer {{token}}
Content-Type: application/json

{
  "first_name": "Jane",
  "last_name": "Smith"
}
```

## 🎯 **Test Scripts**

### Response Validation
```javascript
// Test successful registration
pm.test("Registration successful", function () {
    pm.response.to.have.status(201);
    const response = pm.response.json();
    pm.expect(response).to.have.property('token');
    pm.expect(response).to.have.property('user');
    pm.expect(response.user).to.have.property('email');
});

// Test successful login
pm.test("Login successful", function () {
    pm.response.to.have.status(200);
    const response = pm.response.json();
    pm.expect(response).to.have.property('token');
    pm.expect(response).to.have.property('user');
});

// Test profile retrieval
pm.test("Profile retrieved successfully", function () {
    pm.response.to.have.status(200);
    const response = pm.response.json();
    pm.expect(response).to.have.property('id');
    pm.expect(response).to.have.property('email');
    pm.expect(response).to.have.property('first_name');
    pm.expect(response).to.have.property('last_name');
});
```

## 🔧 **Environment Setup**

### 1. Create Environment
1. Click the "Environments" tab in Postman
2. Click "Add" to create new environment
3. Name it "CPFTW Local Development"

### 2. Add Variables
```
base_url: http://localhost:8080
token: (leave empty)
```

### 3. Select Environment
1. Select "CPFTW Local Development" from environment dropdown
2. Verify variables are loaded

## 🚨 **Troubleshooting**

### Common Issues

#### 1. "Could not get any response"
- **Check:** Is the server running?
- **Solution:** Start server with `go run cmd/server/main.go`

#### 2. "Invalid token" errors
- **Check:** Is the token being saved correctly?
- **Solution:** Check environment variables and token value

#### 3. "authorization header required"
- **Check:** Is the Authorization header present?
- **Solution:** Verify token is set in environment

#### 4. Rate limiting errors
- **Check:** How many requests have you made?
- **Solution:** Wait 1 minute before making more requests

### Debug Steps
1. **Check Environment:** Verify variables are loaded
2. **Check Headers:** Ensure Authorization header is present
3. **Check Token:** Verify token value in environment
4. **Check Server:** Ensure server is running and accessible
5. **Check Logs:** Review server console output

## 📊 **Response Examples**

### Successful Registration (201)
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "email": "test@example.com",
    "first_name": "John",
    "last_name": "Doe"
  }
}
```

### Successful Login (200)
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "email": "test@example.com",
    "first_name": "John",
    "last_name": "Doe"
  }
}
```

### User Profile (200)
```json
{
  "id": 1,
  "email": "test@example.com",
  "first_name": "John",
  "last_name": "Doe"
}
```

### Error Response (400/401/404/500)
```json
{
  "error": "Error message description"
}
```

## 📖 **Next Steps**

- Read [API Overview](./api-overview.md) for general information
- Check [User Management](./user-management.md) for endpoint details
- Review [Error Handling](./error-handling.md) for troubleshooting
- Test all endpoints using this collection
