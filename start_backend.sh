#!/bin/bash

echo "🚀 Starting FitHome Backend Server..."
echo ""

cd fithome_backend

# Check if .env exists
if [ ! -f .env ]; then
    echo "❌ Error: .env file not found!"
    echo "Please copy .env.example to .env"
    exit 1
fi

# Check MySQL connection
echo "📊 Checking MySQL connection..."
php artisan db:show 2>/dev/null
if [ $? -ne 0 ]; then
    echo "⚠️  Warning: Cannot connect to MySQL"
    echo "Please make sure MySQL is running and database 'fithome_app' exists"
    echo ""
fi

# Clear cache
echo "🧹 Clearing cache..."
php artisan config:clear
php artisan cache:clear

echo ""
echo "✅ Starting Laravel development server on http://localhost:8000"
echo "Press Ctrl+C to stop"
echo ""

php artisan serve
