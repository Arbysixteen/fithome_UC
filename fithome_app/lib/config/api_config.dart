class ApiConfig {
  static const String baseUrl = 'http://localhost:8000/api';
  
  static const String login = '$baseUrl/auth/login';
  static const String register = '$baseUrl/auth/register';
  static const String logout = '$baseUrl/auth/logout';
  
  static const String profile = '$baseUrl/user/profile';
  static const String updateProfile = '$baseUrl/user/profile/update';
  
  static const String todayWorkout = '$baseUrl/workout/today';
  static const String completeWorkout = '$baseUrl/workout/complete';
  static const String workoutHistory = '$baseUrl/workout/history';
  static const String weeklyProgress = '$baseUrl/workout/progress/weekly';
  static const String monthlyProgress = '$baseUrl/workout/progress/monthly';
}
