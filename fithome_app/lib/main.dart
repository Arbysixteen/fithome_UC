import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'config/app_colors.dart';
import 'services/auth_service.dart';
import 'services/api_service.dart';
import 'viewmodels/auth_viewmodel.dart';
import 'viewmodels/workout_viewmodel.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'AIzaSyDzba_2S9BboyrLjwMPcFhfmblHnETekuc',
        appId: '1:633067084418:ios:6a89a3dd33d3c63017f29b',
        messagingSenderId: '633067084418',
        projectId: 'fithome-bfc26',
        storageBucket: 'fithome-bfc26.firebasestorage.app',
        iosBundleId: 'com.fithome.fit',
        databaseURL: 'https://fithome-bfc26-default-rtdb.asia-southeast1.firebasedatabase.app',
      ),
    );
    print('✅ Firebase initialized successfully');
  } catch (e) {
    print('❌ Firebase initialization error: $e');
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final apiService = ApiService(authService);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthViewModel(authService, apiService),
        ),
        ChangeNotifierProvider(
          create: (_) => WorkoutViewModel(apiService),
        ),
      ],
      child: MaterialApp(
        title: 'FitHome',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: AppColors.background,
          primaryColor: AppColors.primary,
          fontFamily: GoogleFonts.poppins().fontFamily,
          colorScheme: const ColorScheme.dark(
            primary: AppColors.primary,
            secondary: AppColors.secondary,
            surface: AppColors.cardBackground,
            error: AppColors.error,
          ),
          useMaterial3: true,
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
