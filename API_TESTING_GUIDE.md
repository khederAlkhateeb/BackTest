# Bank API - Quick Testing Guide

## Prerequisites
- Laravel development server running: `php artisan serve`
- API available at: `http://localhost:8000/api`
- Use curl, Postman, or any HTTP client

## 1. Health Check

### Request
```bash
curl -X GET http://localhost:8000/api/health
```

### Expected Response (200)
```json
{
  "status": "ok"
}
```

---

## 2. User Registration

### Request
```bash
curl -X POST http://localhost:8000/api/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "password": "password123",
    "password_confirmation": "password123"
  }'
```

### Expected Response (201)
```json
{
  "message": "User registered successfully",
  "data": {
    "id": 1,
    "name": "John Doe",
    "email": "john@example.com"
  }
}
```

### Error Response (422) - Validation Error
```json
{
  "message": "Validation failed",
  "errors": {
    "email": ["The email has already been taken."],
    "password": ["The password field must match."]
  }
}
```

---

## 3. User Login

### Request
```bash
curl -X POST http://localhost:8000/api/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123"
  }'
```

### Expected Response (200)
```json
{
  "message": "Login successful",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImlhdCI6MTYyMzA1MzI0OCwiZXhwIjoxNjIzMDU2ODQ4fQ.abcdefg...",
    "token_type": "Bearer",
    "expires_in": 3600,
    "user": {
      "id": 1,
      "name": "John Doe",
      "email": "john@example.com"
    }
  }
}
```

### Save Token
Store the token for protected endpoints:
```bash
TOKEN="your_token_here"
```

### Error Response (401)
```json
{
  "message": "Invalid email or password"
}
```

---

## 4. Get Current User Profile

### Request
```bash
curl -X GET http://localhost:8000/api/me \
  -H "Authorization: Bearer $TOKEN"
```

### Expected Response (200)
```json
{
  "message": "User information retrieved successfully",
  "data": {
    "id": 1,
    "name": "John Doe",
    "email": "john@example.com"
  }
}
```

### Error Response (401) - Missing Token
```json
{
  "message": "Unauthorized"
}
```

---

## 5. Refresh Token

### Request
```bash
curl -X POST http://localhost:8000/api/refresh \
  -H "Authorization: Bearer $TOKEN"
```

### Expected Response (200)
```json
{
  "message": "Token refreshed successfully",
  "data": {
    "token": "new_jwt_token_here",
    "token_type": "Bearer",
    "expires_in": 3600
  }
}
```

### Update Token
```bash
TOKEN="new_token_from_response"
```

---

## 6. Logout

### Request
```bash
curl -X POST http://localhost:8000/api/logout \
  -H "Authorization: Bearer $TOKEN"
```

### Expected Response (200)
```json
{
  "message": "Logout successful",
  "data": null
}
```

### Verify Logout
Try to access protected endpoint - should get 401:
```bash
curl -X GET http://localhost:8000/api/me \
  -H "Authorization: Bearer $TOKEN"
```

---

## Complete Test Script

Save as `test-api.sh`:

```bash
#!/bin/bash

API_URL="http://localhost:8000/api"
EMAIL="testuser@example.com"
PASSWORD="password123"
NAME="Test User"

echo "=== Testing Bank API ==="
echo ""

# 1. Health Check
echo "1. Health Check..."
curl -s -X GET $API_URL/health | jq .
echo ""

# 2. Register
echo "2. Registering user..."
REGISTER=$(curl -s -X POST $API_URL/register \
  -H "Content-Type: application/json" \
  -d "{
    \"name\": \"$NAME\",
    \"email\": \"$EMAIL\",
    \"password\": \"$PASSWORD\",
    \"password_confirmation\": \"$PASSWORD\"
  }")
echo $REGISTER | jq .
echo ""

# 3. Login
echo "3. Logging in..."
LOGIN=$(curl -s -X POST $API_URL/login \
  -H "Content-Type: application/json" \
  -d "{
    \"email\": \"$EMAIL\",
    \"password\": \"$PASSWORD\"
  }")
echo $LOGIN | jq .
TOKEN=$(echo $LOGIN | jq -r '.data.token')
echo "Token: $TOKEN"
echo ""

# 4. Get User Info
echo "4. Getting user profile..."
curl -s -X GET $API_URL/me \
  -H "Authorization: Bearer $TOKEN" | jq .
echo ""

# 5. Refresh Token
echo "5. Refreshing token..."
REFRESH=$(curl -s -X POST $API_URL/refresh \
  -H "Authorization: Bearer $TOKEN")
echo $REFRESH | jq .
NEW_TOKEN=$(echo $REFRESH | jq -r '.data.token')
echo "New Token: $NEW_TOKEN"
echo ""

# 6. Logout
echo "6. Logging out..."
curl -s -X POST $API_URL/logout \
  -H "Authorization: Bearer $NEW_TOKEN" | jq .
echo ""

# 7. Verify Logout
echo "7. Trying to access after logout (should fail)..."
curl -s -X GET $API_URL/me \
  -H "Authorization: Bearer $NEW_TOKEN" | jq .
echo ""

echo "=== Testing Complete ==="
```

Run the script:
```bash
chmod +x test-api.sh
./test-api.sh
```

---

## Postman Collection

### Import to Postman
Create a new collection with these requests:

#### 1. Register
- **Method:** POST
- **URL:** `{{base_url}}/register`
- **Headers:** `Content-Type: application/json`
- **Body:**
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123",
  "password_confirmation": "password123"
}
```

#### 2. Login
- **Method:** POST
- **URL:** `{{base_url}}/login`
- **Headers:** `Content-Type: application/json`
- **Body:**
```json
{
  "email": "john@example.com",
  "password": "password123"
}
```
- **Tests:** Save token
```javascript
var jsonData = pm.response.json();
pm.environment.set("token", jsonData.data.token);
```

#### 3. Get Profile
- **Method:** GET
- **URL:** `{{base_url}}/me`
- **Headers:** `Authorization: Bearer {{token}}`

#### 4. Refresh Token
- **Method:** POST
- **URL:** `{{base_url}}/refresh`
- **Headers:** `Authorization: Bearer {{token}}`
- **Tests:** Update token
```javascript
var jsonData = pm.response.json();
pm.environment.set("token", jsonData.data.token);
```

#### 5. Logout
- **Method:** POST
- **URL:** `{{base_url}}/logout`
- **Headers:** `Authorization: Bearer {{token}}`

### Environment Variables
Set `base_url` to `http://localhost:8000/api`

---

## Common Issues

### 401 Unauthorized
- Token might be expired (usually after 60 minutes)
- Use refresh endpoint to get new token
- Token format should be: `Authorization: Bearer <token>`

### 422 Validation Error
- Check required fields: name, email, password
- Email must be unique
- Password confirmation must match
- Ensure Content-Type is `application/json`

### 500 Internal Server Error
- Check Laravel logs: `storage/logs/laravel.log`
- Ensure database migrations ran: `php artisan migrate`
- Verify JWT secret is set: `php artisan jwt:secret`

### CORS Error in Frontend
- Update `config/cors.php` with frontend URL
- Clear cache: `php artisan config:clear`

---

## Tips

1. **Store Token Securely:** In real apps, use secure storage
2. **Token Refresh:** Refresh token before expiration
3. **Error Handling:** Always check response status codes
4. **Rate Limiting:** Consider adding rate limiting for login
5. **Logging:** Monitor API usage in logs

---

Happy Testing! 🎉
