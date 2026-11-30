#!/usr/bin/env bash
echo "Installing Composer dependencies..."
composer install --no-dev --working-dir=/var/www/html --no-interaction --optimize-autoloader

echo "Caching config..."
php artisan config:cache

echo "Caching routes..."
php artisan route:cache

echo "Running migrations..."
php artisan migrate --force
