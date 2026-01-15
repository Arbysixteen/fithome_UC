import 'package:flutter/foundation.dart';
import '../services/api_service.dart';
import '../models/workout_model.dart';

class WorkoutViewModel extends ChangeNotifier {
  final ApiService _apiService;

  WorkoutViewModel(this._apiService);

  bool _isLoading = false;
  String? _errorMessage;
  WorkoutModel? _todayWorkout;
  List<WorkoutModel> _workoutHistory = [];
  Map<String, dynamic>? _weeklyProgress;
  Map<String, dynamic>? _monthlyProgress;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  WorkoutModel? get todayWorkout => _todayWorkout;
  List<WorkoutModel> get workoutHistory => _workoutHistory;
  Map<String, dynamic>? get weeklyProgress => _weeklyProgress;
  Map<String, dynamic>? get monthlyProgress => _monthlyProgress;

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void setError(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  Future<void> fetchTodayWorkout() async {
    try {
      setLoading(true);
      setError(null);

      final response = await _apiService.getTodayWorkout();
      if (response != null && response['data'] != null) {
        _todayWorkout = WorkoutModel.fromJson(response['data']);
      }

      setLoading(false);
    } catch (e) {
      setError('Failed to fetch today\'s workout: $e');
      setLoading(false);
    }
  }

  Future<bool> completeWorkout(String workoutId) async {
    try {
      setLoading(true);
      setError(null);

      await _apiService.completeWorkout(workoutId);
      await fetchTodayWorkout();
      await fetchWorkoutHistory();

      setLoading(false);
      return true;
    } catch (e) {
      setError('Failed to complete workout: $e');
      setLoading(false);
      return false;
    }
  }

  Future<void> fetchWorkoutHistory() async {
    try {
      final response = await _apiService.getWorkoutHistory();
      if (response != null && response['data'] != null) {
        _workoutHistory = (response['data'] as List)
            .map((json) => WorkoutModel.fromJson(json))
            .toList();
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching workout history: $e');
      }
    }
  }

  Future<void> fetchWeeklyProgress() async {
    try {
      final response = await _apiService.getWeeklyProgress();
      if (response != null && response['data'] != null) {
        _weeklyProgress = response['data'];
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching weekly progress: $e');
      }
    }
  }

  Future<void> fetchMonthlyProgress() async {
    try {
      final response = await _apiService.getMonthlyProgress();
      if (response != null && response['data'] != null) {
        _monthlyProgress = response['data'];
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching monthly progress: $e');
      }
    }
  }

  void refreshAllData() {
    fetchTodayWorkout();
    fetchWorkoutHistory();
    fetchWeeklyProgress();
    fetchMonthlyProgress();
  }
}
