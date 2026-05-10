# 🚀 Bank API - Quick Start Guide

## 📋 What's Included

✅ Laravel 13.7 REST API with JWT authentication
✅ User registration, login, and profile management
✅ Protected endpoints with JWT tokens
✅ CORS configured for frontend integration
✅ PostgreSQL support for production (Render)
✅ SQLite for local development
✅ Complete documentation and testing guides

## ⚡ Quick Start (5 minutes)

### 1. Start Development Server
```bash
cd bank-backend
php artisan serve
```
**API URL:** `http://localhost:8000/api`

### 2. Register a User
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

### 3. Login
```bash
curl -X POST http://localhost:8000/api/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123"
  }'
```
**Save the token from response!**

### 4. Use Protected Endpoints
```bash
curl -X GET http://localhost:8000/api/me \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

## 📚 Documentation Files

| File | Purpose |
|------|---------|
| **SETUP_GUIDE.md** | Complete setup & deployment documentation |
| **API_TESTING_GUIDE.md** | Detailed API testing examples & scripts |
| **IMPLEMENTATION_SUMMARY.md** | What was created and how it works |
| **Bank_API.postman_collection.json** | Ready-to-import Postman collection |

## 🔑 API Endpoints

### Public Endpoints
- `GET /api/health` - Health check
- `POST /api/register` - Register new user
- `POST /api/login` - Login user

### Protected Endpoints (require JWT token)
- `GET /api/me` - Get current user
- `POST /api/refresh` - Refresh token
- `POST /api/logout` - Logout user

## 📁 Key Files Created

```
app/
├── Http/Controllers/
│   ├── AuthController.php      ← Authentication logic
│   ├── HealthController.php    ← Health endpoint
│   └── Controller.php          ← Response helpers
└── Models/User.php             ← JWT implementation

routes/api.php                   ← All API routes

config/
├── auth.php                     ← JWT guard config
├── cors.php                     ← CORS settings
└── jwt.php                      ← JWT settings

database/migrations/
└── add_api_token_to_users_table.php

.env                             ← Environment config
build.sh                         ← Render build script
```

## 🎯 Common Tasks

### Generate JWT Secret
```bash
php artisan jwt:secret
```

### Run Database Migrations
```bash
php artisan migrate
```

### Clear Cache
```bash
php artisan config:clear
```

### View All Routes
```bash
php artisan route:list --path=api
```

## 🚀 Deploy to Render

### Step 1: Create Environment Variables
```
APP_NAME=BankAPI
APP_ENV=production
APP_DEBUG=false
APP_URL=https://your-api.onrender.com
AUTH_GUARD=api
DB_CONNECTION=pgsql
DB_HOST=<from Render>
DB_PORT=5432
DB_DATABASE=bank_db
DB_USERNAME=<from Render>
DB_PASSWORD=<from Render>
JWT_SECRET=<from jwt:secret>
```

### Step 2: Set Build Command
```bash
./build.sh
```

### Step 3: Set Start Command
```bash
php artisan serve --host=0.0.0.0 --port=8000
```

### Step 4: Connect to PostgreSQL
Link your Render PostgreSQL database to the service

## ✅ Verification Checklist

- [ ] Development server runs: `php artisan serve`
- [ ] Routes visible: `php artisan route:list --path=api`
- [ ] Can register user: `POST /api/register`
- [ ] Can login: `POST /api/login`
- [ ] JWT token works: `GET /api/me` with token
- [ ] Token refresh works: `POST /api/refresh`
- [ ] Logout works: `POST /api/logout`
- [ ] CORS configured in `config/cors.php`
- [ ] Database migrations run
- [ ] No errors in `storage/logs/laravel.log`

## 🐛 Troubleshooting

### Can't connect to database
- Check `DB_CONNECTION` in `.env`
- For local: Use `sqlite`
- For Render: Use `pgsql` with Render credentials

### JWT errors
- Regenerate secret: `php artisan jwt:secret`
- Check token format: `Authorization: Bearer <token>`
- Token expires in 60 minutes (refresh with `/refresh`)

### CORS errors
- Check frontend URL in `config/cors.php`
- Clear cache: `php artisan config:clear`
- Ensure `Content-Type: application/json`

### Route not found
- Verify routes in `routes/api.php`
- Clear route cache: `php artisan route:clear`
- Check bootstrap/app.php has api routes

## 📞 Support Resources

- **Laravel Docs:** https://laravel.com/docs
- **JWT Auth:** https://jwt-auth.readthedocs.io
- **Render Docs:** https://render.com/docs
- **API Guide:** See SETUP_GUIDE.md
- **Testing Guide:** See API_TESTING_GUIDE.md

## 🎉 You're Ready!

Your Bank API is fully set up and ready to:
- Handle user registration and authentication
- Issue and validate JWT tokens
- Serve API requests to your frontend
- Deploy to production on Render
- Scale with proper database configuration

**Next:** Import the Postman collection or follow the testing guide to verify everything works!

---

**Questions?** Check the documentation files included in the project.
