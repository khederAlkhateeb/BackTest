#!/usr/bin/env bash
set -e

echo "Building Bank API..."

# Install dependencies
composer install --no-dev --optimize-autoloader

# Generate app key if not exists
php artisan key:generate --force

# Generate JWT secret
php artisan jwt:secret --force

# Run database migrations
php artisan migrate --force

# Cache configuration for performance
php artisan config:cache

# Cache routes for performance
php artisan route:cache

echo "Build completed successfully!"
