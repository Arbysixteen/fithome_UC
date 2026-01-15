class WorkoutModel {
  final String id;
  final String userId;
  final String name;
  final String description;
  final String category;
  final int duration;
  final int calories;
  final String difficulty;
  final List<ExerciseModel> exercises;
  final DateTime date;
  final bool isCompleted;
  final DateTime? completedAt;

  WorkoutModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.description,
    required this.category,
    required this.duration,
    required this.calories,
    required this.difficulty,
    required this.exercises,
    required this.date,
    this.isCompleted = false,
    this.completedAt,
  });

  factory WorkoutModel.fromJson(Map<String, dynamic> json) {
    return WorkoutModel(
      id: json['id'].toString(),
      userId: json['user_id'].toString(),
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      duration: json['duration'] ?? 0,
      calories: json['calories'] ?? 0,
      difficulty: json['difficulty'] ?? 'medium',
      exercises: (json['exercises'] as List?)
              ?.map((e) => ExerciseModel.fromJson(e))
              .toList() ?? [],
      date: json['date'] != null ? DateTime.parse(json['date']) : DateTime.now(),
      isCompleted: json['is_completed'] == 1 || json['is_completed'] == true,
      completedAt: json['completed_at'] != null ? DateTime.parse(json['completed_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'description': description,
      'category': category,
      'duration': duration,
      'calories': calories,
      'difficulty': difficulty,
      'exercises': exercises.map((e) => e.toJson()).toList(),
      'date': date.toIso8601String(),
      'is_completed': isCompleted,
      'completed_at': completedAt?.toIso8601String(),
    };
  }
}

class ExerciseModel {
  final String id;
  final String name;
  final String description;
  final int sets;
  final int reps;
  final int? duration;
  final String? imageUrl;
  final bool isCompleted;

  ExerciseModel({
    required this.id,
    required this.name,
    required this.description,
    required this.sets,
    required this.reps,
    this.duration,
    this.imageUrl,
    this.isCompleted = false,
  });

  factory ExerciseModel.fromJson(Map<String, dynamic> json) {
    return ExerciseModel(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      sets: json['sets'] ?? 1,
      reps: json['reps'] ?? 10,
      duration: json['duration'],
      imageUrl: json['image_url'],
      isCompleted: json['is_completed'] == 1 || json['is_completed'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'sets': sets,
      'reps': reps,
      'duration': duration,
      'image_url': imageUrl,
      'is_completed': isCompleted,
    };
  }
}
