import 'package:flutter/foundation.dart';
import '../services/auth_service.dart';
import '../services/api_service.dart';
import '../models/user_model.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthService _authService;
  final ApiService _apiService;

  AuthViewModel(this._authService, this._apiService);

  bool _isLoading = false;
  String? _errorMessage;
  UserModel? _currentUser;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  UserModel? get currentUser => _currentUser;
  bool get isAuthenticated => _authService.currentUser != null;

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void setError(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  Future<bool> signIn(String email, String password) async {
    try {
      setLoading(true);
      setError(null);

      final credential = await _authService.signInWithEmailAndPassword(
        email,
        password,
      );

      if (credential.user != null) {
        await _apiService.loginUser(credential.user!.uid);
        await fetchUserProfile();
        setLoading(false);
        return true;
      }

      setLoading(false);
      return false;
    } catch (e) {
      setError(_authService.getFirebaseErrorMessage(e));
      setLoading(false);
      return false;
    }
  }

  Future<bool> signUp(String email, String password) async {
    try {
      setLoading(true);
      setError(null);

      print('Starting signup for email: $email');
      
      final credential = await _authService.createUserWithEmailAndPassword(
        email,
        password,
      );

      print('Firebase signup successful, UID: ${credential.user?.uid}');

      if (credential.user != null) {
        try {
          print('Registering user to backend...');
          await _apiService.registerUser(
            credential.user!.uid,
            credential.user!.email!,
          );
          print('Backend registration successful');
          
          await fetchUserProfile();
          setLoading(false);
          return true;
        } catch (backendError) {
          print('Backend error: $backendError');
          setError('Account created but profile sync failed. Please try logging in.');
          setLoading(false);
          return false;
        }
      }

      setLoading(false);
      return false;
    } catch (e) {
      print('Signup error: $e');
      setError(_authService.getFirebaseErrorMessage(e));
      setLoading(false);
      return false;
    }
  }

  Future<void> signOut() async {
    try {
      setLoading(true);
      await _authService.signOut();
      _currentUser = null;
      setLoading(false);
    } catch (e) {
      setError('Failed to sign out: $e');
      setLoading(false);
    }
  }

  Future<void> fetchUserProfile() async {
    try {
      final response = await _apiService.getUserProfile();
      if (response != null && response['data'] != null) {
        _currentUser = UserModel.fromJson(response['data']);
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching user profile: $e');
      }
    }
  }

  Future<bool> updateProfile(Map<String, dynamic> data) async {
    try {
      setLoading(true);
      setError(null);

      final response = await _apiService.updateUserProfile(data);
      if (response != null && response['data'] != null) {
        _currentUser = UserModel.fromJson(response['data']);
        setLoading(false);
        notifyListeners();
        return true;
      }

      setLoading(false);
      return false;
    } catch (e) {
      setError('Failed to update profile: $e');
      setLoading(false);
      return false;
    }
  }

  Future<void> resetPassword(String email) async {
    try {
      setLoading(true);
      setError(null);
      await _authService.sendPasswordResetEmail(email);
      setLoading(false);
    } catch (e) {
      setError(_authService.getFirebaseErrorMessage(e));
      setLoading(false);
    }
  }
}
