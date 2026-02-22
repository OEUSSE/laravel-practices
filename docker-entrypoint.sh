#!/bin/bash
set -e

# Create Laravel project if not initialized
if [ ! -f /var/www/html/artisan ]; then
    echo "Creating new Laravel project..."
    composer create-project laravel/laravel /tmp/laravel --prefer-dist --no-interaction
    cp -r /tmp/laravel/. /var/www/html/
fi

# Generate app key if not set
if grep -q 'APP_KEY=$' /var/www/html/.env 2>/dev/null || [ ! -f /var/www/html/.env ]; then
    cp /var/www/html/.env.example /var/www/html/.env 2>/dev/null || true
    php artisan key:generate --force
fi

exec php artisan serve --host=0.0.0.0 --port=8000
