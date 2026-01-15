# FitHome - Auto-Generated Daily Workout App

Aplikasi iOS untuk workout harian otomatis yang dipersonalisasi berdasarkan data fisik pengguna.

## 📋 Deskripsi Proyek

FitHome adalah aplikasi mobile workout yang menggunakan:
- **Flutter** untuk iOS app
- **Firebase Authentication** untuk login/register
- **Laravel REST API** untuk backend
- **MySQL** untuk database (localhost)

## 🏗️ Struktur Proyek

```
FITHOME/
├── fithome_app/          # Flutter iOS Application
│   ├── lib/
│   │   ├── config/       # Konfigurasi (API, Colors)
│   │   ├── models/       # Data models (User, Workout, Exercise)
│   │   ├── services/     # Services (Auth, API)
│   │   ├── viewmodels/   # State management (Provider)
│   │   ├── screens/      # UI Screens
│   │   └── widgets/      # Reusable widgets
│   └── ios/              # iOS specific files
│
├── fithome_backend/      # Laravel REST API
│   ├── app/
│   │   ├── Models/       # Eloquent Models
│   │   └── Http/Controllers/  # API Controllers
│   ├── database/migrations/   # Database schema
│   └── routes/api.php    # API routes
│
└── README.md
```

## 🎯 Fitur Utama

### 1. **Authentication**
- Register dengan email/password (Firebase)
- Login dengan email/password
- Auto-login dengan session

### 2. **Profile Setup**
- Input data fisik (tinggi, berat, umur)
- Pilih gender (male/female)
- Pilih fitness goal:
  - Lose Weight
  - Build Muscle
  - Stay Fit
  - Improve Endurance

### 3. **Auto-Generated Workout**
- Workout harian dibuat otomatis berdasarkan:
  - BMI (Body Mass Index)
  - Fitness goal
  - Level kesulitan yang disesuaikan
- Setiap workout mencakup:
  - 4-5 exercises
  - Sets, reps, dan duration
  - Estimated calories burned
  - Total duration

### 4. **Progress Tracking**
- Weekly stats (workouts, calories, minutes)
- Workout streak counter
- Monthly progress
- Visual chart (bar graph)
- Complete workout history

### 5. **UI/UX Modern**
- Dark theme sporty
- Smooth animations
- Gradient colors
- Interactive cards
- Responsive design

## 🚀 Setup Instructions

### A. Prerequisites

1. **Flutter SDK** (versi terbaru)
2. **Xcode** (untuk iOS development)
3. **PHP 8.x** dan **Composer**
4. **MySQL** (harus running di localhost)
5. **Node.js** (optional)

### B. Database Setup

1. Buka MySQL dan buat database:
```sql
CREATE DATABASE fithome_app;
```

2. Database sudah otomatis ter-configure di Laravel `.env`:
```
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=fithome_app
DB_USERNAME=root
DB_PASSWORD=
```

### C. Backend Setup (Laravel)

1. Masuk ke folder backend:
```bash
cd fithome_backend
```

2. Install dependencies:
```bash
composer install
```

3. Migrations sudah dijalankan. Untuk reset ulang database:
```bash
php artisan migrate:fresh
```

4. Jalankan Laravel server:
```bash
php artisan serve
```

Server akan berjalan di `http://localhost:8000`

### D. Firebase Setup untuk iOS

1. **Buat Firebase Project**:
   - Kunjungi https://console.firebase.google.com/
   - Klik "Add project"
   - Beri nama: "FitHome"
   - Disable Google Analytics (optional)

2. **Setup iOS App di Firebase**:
   - Klik "Add app" → pilih iOS
   - Bundle ID: `com.fithome.fithomeApp`
   - Download `GoogleService-Info.plist`

3. **Copy file ke project**:
```bash
# Copy GoogleService-Info.plist ke folder ios
cp ~/Downloads/GoogleService-Info.plist fithome_app/ios/Runner/
```

4. **Enable Authentication di Firebase Console**:
   - Buka Firebase Console → Authentication
   - Klik "Get Started"
   - Enable "Email/Password" provider

### E. Flutter App Setup

1. Masuk ke folder app:
```bash
cd fithome_app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Update iOS Podfile (sudah di-configure):
```bash
cd ios
pod install
cd ..
```

4. **PENTING**: Pastikan `GoogleService-Info.plist` ada di `ios/Runner/`

5. Jalankan app di iOS Simulator:
```bash
flutter run
```

## 📱 Cara Menggunakan Aplikasi

### 1. **First Time Setup**
1. Buka aplikasi
2. Klik "Sign Up" untuk register
3. Isi email dan password
4. Complete profile:
   - Nama lengkap
   - Tinggi badan (cm)
   - Berat badan (kg)
   - Umur
   - Gender
   - Fitness goal

### 2. **Daily Workout**
1. Login ke aplikasi
2. Home screen akan menampilkan workout hari ini
3. Klik workout card untuk melihat detail
4. Lihat daftar exercises dengan sets/reps
5. Setelah selesai, klik "Complete Workout"

### 3. **Progress Tracking**
1. Tap icon "Progress" di bottom navigation
2. Lihat weekly stats dan chart
3. Scroll down untuk workout history

### 4. **Profile Management**
1. Tap icon "Profile" di bottom navigation
2. Lihat stats fisik dan BMI
3. Klik "Edit Profile" untuk update data
4. Klik "Sign Out" untuk logout

## 🎨 Design System

### Colors
- **Primary**: Purple gradient (#6C63FF → #8C7CFF)
- **Secondary**: Pink gradient (#FF6584 → #FF8FA3)
- **Accent**: Cyan (#00D9FF)
- **Background**: Dark (#0F0F1E)
- **Card**: Dark blue (#1A1A2E)

### Typography
- Font: Poppins (via Google Fonts)
- Dark theme optimized
- High contrast untuk readability

## 🔧 API Endpoints

### Authentication
```
POST /api/auth/register
POST /api/auth/login
POST /api/auth/logout
```

### User Profile
```
GET  /api/user/profile
PUT  /api/user/profile/update
```

### Workouts
```
GET  /api/workout/today
POST /api/workout/complete
GET  /api/workout/history
GET  /api/workout/progress/weekly
GET  /api/workout/progress/monthly
```

## 🔐 Authentication Flow

1. User register/login via Firebase
2. Firebase returns UID + ID Token
3. App sends UID to Laravel untuk create/get user
4. Subsequent requests include Firebase ID Token di header
5. Laravel middleware extract UID dari token
6. Controllers gunakan UID untuk query user data

## 📊 Database Schema

### users
- id, uid (Firebase), email, name
- height, weight, age, gender, goal
- timestamps

### workouts
- id, user_id, name, description
- category, duration, calories, difficulty
- date, is_completed, completed_at
- timestamps

### exercises
- id, workout_id, name, description
- sets, reps, duration, image_url, order
- timestamps

### workout_history
- id, user_id, workout_id
- completed_at, calories_burned, duration_minutes
- timestamps

## 🐛 Troubleshooting

### Issue: "No GoogleService-Info.plist found"
**Solution**: Pastikan file ada di `ios/Runner/` dan sudah di-add ke Xcode project

### Issue: "Network error" saat fetch workout
**Solution**: 
1. Pastikan Laravel server running (`php artisan serve`)
2. Check API URL di `lib/config/api_config.dart`
3. Untuk iOS Simulator, gunakan `http://localhost:8000` atau `http://127.0.0.1:8000`

### Issue: Database connection error
**Solution**:
1. Pastikan MySQL running
2. Check database `fithome_app` exists
3. Verify credentials di `.env`
4. Run `php artisan migrate:fresh`

### Issue: Firebase auth error
**Solution**:
1. Verify `GoogleService-Info.plist` di iOS project
2. Check Bundle ID match dengan Firebase console
3. Verify Email/Password provider enabled

## 📝 Notes

- App ini dibuat untuk **iOS only** (sesuai request)
- Backend API running di **localhost:8000**
- Database MySQL di **localhost** dengan nama **fithome_app**
- Semua data disimpan di MySQL, bukan Firebase
- Firebase hanya untuk authentication

## 👨‍💻 Development

### Hot Reload
```bash
# Flutter mendukung hot reload
# Tekan 'r' di terminal saat app running
# Atau save file untuk auto reload
```

### Debug Mode
```bash
flutter run --debug
```

### Build for Release (iOS)
```bash
flutter build ios --release
```

## 🎓 Tech Stack Details

**Frontend:**
- Flutter 3.x
- Provider (State Management)
- Firebase Auth
- Google Fonts
- FL Chart (untuk graphs)
- Lottie (untuk animations)

**Backend:**
- Laravel 11.x
- MySQL 8.x
- RESTful API
- Eloquent ORM

**Authentication:**
- Firebase Authentication
- JWT-like token validation

## ✅ Checklist Testing

- [ ] Register user baru
- [ ] Login dengan user yang sudah ada
- [ ] Complete profile setup
- [ ] Generate workout pertama kali
- [ ] Complete workout
- [ ] View workout history
- [ ] Check weekly progress
- [ ] Update profile
- [ ] Logout dan login kembali

---

**Dibuat untuk**: AFL1 Mobile Application Development  
**Universitas**: Ciputra Surabaya  
**Tahun**: 2025
