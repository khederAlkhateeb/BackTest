# Bank Backend API

A Laravel-based REST API for bank operations with JWT authentication and CORS support.

## Features

- **JWT Authentication**: Secure token-based authentication using tymon/jwt-auth
- **User Registration**: New user registration with email validation
- **User Login**: Authenticate and receive JWT tokens
- **Token Refresh**: Refresh expired tokens
- **Logout**: Invalidate current token
- **User Profile**: Retrieve authenticated user information
- **Health Check**: API health status endpoint
- **CORS**: Cross-Origin Resource Sharing configured for frontend
- **Unified API Responses**: Consistent response format across all endpoints

## Project Structure

```
bank-backend/
├── app/
│   ├── Http/
│   │   ├── Controllers/
│   │   │   ├── AuthController.php    # Authentication endpoints
│   │   │   ├── HealthController.php  # Health check endpoint
│   │   │   └── Controller.php        # Base controller with helper methods
│   │   └── Middleware/
│   ├── Models/
│   │   └── User.php                 # User model with JWT support
├── config/
│   ├── auth.php                     # Authentication configuration
│   ├── cors.php                     # CORS configuration
│   ├── jwt.php                      # JWT configuration
├── database/
│   ├── migrations/                  # Database migrations
│   │   ├── create_users_table.php
│   │   └── add_api_token_to_users_table.php
├── routes/
│   ├── api.php                      # API routes
│   └── web.php                      # Web routes
├── .env                             # Environment variables
├── build.sh                         # Build script for Render
└── composer.json                    # Project dependencies
```

## Installation

### Prerequisites
- PHP 8.3+
- Composer
- Node.js (optional, for frontend integration)

### Setup Steps

1. **Clone/Navigate to Project**
   ```bash
   cd bank-backend
   ```

2. **Install Dependencies**
   ```bash
   composer install
   ```

3. **Generate Application Key**
   ```bash
   php artisan key:generate
   ```

4. **Generate JWT Secret**
   ```bash
   php artisan jwt:secret
   ```

5. **Run Migrations**
   ```bash
   php artisan migrate
   ```

6. **Start Development Server**
   ```bash
   php artisan serve
   ```

The API will be available at `http://localhost:8000/api`

## API Endpoints

### Authentication

#### Register New User
```
POST /api/register
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123",
  "password_confirmation": "password123"
}
```

**Response:**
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

#### Login
```
POST /api/login
Content-Type: application/json

{
  "email": "john@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "message": "Login successful",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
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

#### Get Current User
```
GET /api/me
Authorization: Bearer <token>
```

**Response:**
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

#### Refresh Token
```
POST /api/refresh
Authorization: Bearer <token>
```

**Response:**
```json
{
  "message": "Token refreshed successfully",
  "data": {
    "token": "new_token_here",
    "token_type": "Bearer",
    "expires_in": 3600
  }
}
```

#### Logout
```
POST /api/logout
Authorization: Bearer <token>
```

**Response:**
```json
{
  "message": "Logout successful",
  "data": null
}
```

### Health

#### Health Check
```
GET /api/health
```

**Response:**
```json
{
  "status": "ok"
}
```

## Environment Configuration

Update `.env` file with your settings:

```env
# Application
APP_NAME=BankAPI
APP_ENV=production
APP_DEBUG=false
APP_URL=https://bank-api.onrender.com

# Authentication
AUTH_GUARD=api

# Database (SQLite for development, PostgreSQL for production)
DB_CONNECTION=sqlite

# For Production (Render):
# DB_CONNECTION=pgsql
# DB_HOST=your-render-db-host
# DB_PORT=5432
# DB_DATABASE=bank_db
# DB_USERNAME=bank_user
# DB_PASSWORD=your-password

# JWT
JWT_SECRET=<generated-by-jwt:secret>
JWT_TTL=60
JWT_REFRESH_TTL=20160

# CORS
CORS_ALLOWED_ORIGINS=https://bank-frontend.onrender.com
```

## Response Format

### Success Response
```json
{
  "message": "Operation successful",
  "data": { /* data here */ }
}
```

### Error Response
```json
{
  "message": "Validation failed",
  "errors": {
    "email": ["The email field is required"],
    "password": ["The password must be at least 6 characters"]
  }
}
```

### Unauthorized Response
```json
{
  "message": "Unauthorized"
}
```

## CORS Configuration

The API is configured to accept requests from:
- `https://bank-frontend.onrender.com` (Production)
- `http://localhost:3000` (Development)
- `http://localhost:8080` (Development)

Allowed methods: `GET`, `POST`, `PUT`, `DELETE`, `OPTIONS`

## Deployment to Render

### 1. Create Render Service
- Create a new Web Service on Render
- Connect your GitHub repository
- Set Environment: Node/Python runtime (will use PHP)

### 2. Build Command
```bash
./build.sh
```

### 3. Start Command
```bash
php artisan serve --host=0.0.0.0 --port=8000
```

### 4. Environment Variables
Set in Render dashboard:
```
APP_NAME=BankAPI
APP_ENV=production
APP_DEBUG=false
APP_URL=https://your-render-url.onrender.com
AUTH_GUARD=api

DB_CONNECTION=pgsql
DB_HOST=<render-postgres-host>
DB_PORT=5432
DB_DATABASE=<database-name>
DB_USERNAME=<username>
DB_PASSWORD=<password>

JWT_SECRET=<your-jwt-secret>
CORS_ALLOWED_ORIGINS=https://bank-frontend.onrender.com
```

## Database Migrations

The following tables are created:
- `users`: User accounts with id, name, email, password, api_token
- `migrations`: Migration tracking
- `password_reset_tokens`: Password reset functionality
- `sessions`: Session management

## Security Considerations

- JWT tokens expire after 60 minutes (configurable via `JWT_TTL`)
- Passwords are hashed using bcrypt
- CORS is restricted to specified origins
- All sensitive data is hidden from API responses
- SQL injection protection via Eloquent ORM
- CSRF protection (if needed, can be added)

## Development

### Run Tests
```bash
php artisan test
```

### Clear Cache
```bash
php artisan cache:clear
```

### Cache Configuration
```bash
php artisan config:cache
php artisan route:cache
```

## Troubleshooting

### JWT Secret Not Set
```bash
php artisan jwt:secret
```

### Database Connection Issues
- Ensure SQLite file exists: `database/database.sqlite`
- For PostgreSQL: verify credentials in `.env`

### CORS Errors
- Check `config/cors.php` for allowed origins
- Ensure `Authorization` header is sent from frontend

### Token Invalid/Expired
- Get new token using `/api/login`
- Refresh token using `/api/refresh` before expiration

## Support

For issues or questions, refer to:
- [Laravel Documentation](https://laravel.com/docs)
- [JWT Auth Documentation](https://jwt-auth.readthedocs.io)
- [Render Documentation](https://render.com/docs)

## License

This project is licensed under the MIT License.
