#!/bin/bash

echo "📱 Starting FitHome iOS App..."
echo ""

cd fithome_app

# Check if GoogleService-Info.plist exists
if [ ! -f ios/Runner/GoogleService-Info.plist ]; then
    echo "⚠️  Warning: GoogleService-Info.plist not found!"
    echo "Please download it from Firebase Console and place it in ios/Runner/"
    echo ""
    echo "See FIREBASE_SETUP_GUIDE.md for detailed instructions"
    echo ""
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Check if backend is running
echo "🔍 Checking backend server..."
if curl -s http://localhost:8000/api/auth/login >/dev/null 2>&1; then
    echo "✅ Backend server is running"
else
    echo "⚠️  Warning: Backend server is not running on http://localhost:8000"
    echo "Please run ./start_backend.sh in another terminal"
    echo ""
fi

echo ""
echo "📦 Getting Flutter dependencies..."
flutter pub get

echo ""
echo "🏗️  Building iOS app..."
echo ""

flutter run -d iPhone
