import 'dart:convert';
import 'package:http/http.dart' as http;
import 'auth_service.dart';
import '../config/api_config.dart';

class ApiService {
  final AuthService _authService;

  ApiService(this._authService);

  Future<Map<String, String>> _getHeaders() async {
    final token = await _authService.userToken;
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<dynamic> post(String url, Map<String, dynamic> body) async {
    try {
      final headers = await _getHeaders();
      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(body),
      );

      return _handleResponse(response);
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<dynamic> get(String url) async {
    try {
      final headers = await _getHeaders();
      final response = await http.get(
        Uri.parse(url),
        headers: headers,
      );

      return _handleResponse(response);
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<dynamic> put(String url, Map<String, dynamic> body) async {
    try {
      final headers = await _getHeaders();
      final response = await http.put(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(body),
      );

      return _handleResponse(response);
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return null;
      return jsonDecode(response.body);
    } else {
      final errorBody = response.body.isNotEmpty ? jsonDecode(response.body) : {};
      throw Exception(errorBody['message'] ?? 'Request failed with status: ${response.statusCode}');
    }
  }

  Future<dynamic> registerUser(String uid, String email) async {
    return await post(ApiConfig.register, {
      'uid': uid,
      'email': email,
    });
  }

  Future<dynamic> loginUser(String uid) async {
    return await post(ApiConfig.login, {
      'uid': uid,
    });
  }

  Future<dynamic> getUserProfile() async {
    return await get(ApiConfig.profile);
  }

  Future<dynamic> updateUserProfile(Map<String, dynamic> data) async {
    return await put(ApiConfig.updateProfile, data);
  }

  Future<dynamic> getTodayWorkout() async {
    return await get(ApiConfig.todayWorkout);
  }

  Future<dynamic> completeWorkout(String workoutId) async {
    return await post(ApiConfig.completeWorkout, {
      'workout_id': workoutId,
    });
  }

  Future<dynamic> getWorkoutHistory() async {
    return await get(ApiConfig.workoutHistory);
  }

  Future<dynamic> getWeeklyProgress() async {
    return await get(ApiConfig.weeklyProgress);
  }

  Future<dynamic> getMonthlyProgress() async {
    return await get(ApiConfig.monthlyProgress);
  }
}
