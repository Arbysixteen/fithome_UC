class UserModel {
  final String id;
  final String uid;
  final String email;
  final String? name;
  final int? height;
  final int? weight;
  final String? goal;
  final String? gender;
  final int? age;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  UserModel({
    required this.id,
    required this.uid,
    required this.email,
    this.name,
    this.height,
    this.weight,
    this.goal,
    this.gender,
    this.age,
    this.createdAt,
    this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'].toString(),
      uid: json['uid'] ?? '',
      email: json['email'] ?? '',
      name: json['name'],
      height: json['height'] != null ? int.tryParse(json['height'].toString()) : null,
      weight: json['weight'] != null ? int.tryParse(json['weight'].toString()) : null,
      goal: json['goal'],
      gender: json['gender'],
      age: json['age'] != null ? int.tryParse(json['age'].toString()) : null,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uid': uid,
      'email': email,
      'name': name,
      'height': height,
      'weight': weight,
      'goal': goal,
      'gender': gender,
      'age': age,
    };
  }

  double? get bmi {
    if (height != null && weight != null && height! > 0) {
      double heightInMeters = height! / 100;
      return weight! / (heightInMeters * heightInMeters);
    }
    return null;
  }

  String get bmiCategory {
    final bmiValue = bmi;
    if (bmiValue == null) return 'Unknown';
    if (bmiValue < 18.5) return 'Underweight';
    if (bmiValue < 25) return 'Normal';
    if (bmiValue < 30) return 'Overweight';
    return 'Obese';
  }

  bool get isProfileComplete {
    return name != null && 
           height != null && 
           weight != null && 
           goal != null && 
           gender != null && 
           age != null;
  }
}
