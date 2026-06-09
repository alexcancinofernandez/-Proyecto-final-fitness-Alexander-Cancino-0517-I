import 'package:cloud_firestore/cloud_firestore.dart';
import 'exercise_model.dart';

class RoutineModel {
  final String id;
  final String userId;
  final String name;
  final String description;
  final List<ExerciseModel> exercises;
  final DateTime createdAt;
  final bool isPublic;
  final int uses;
  final String? imageUrl;
  final List<String> tags;

  RoutineModel({
    required this.id,
    required this.userId,
    required this.name,
    this.description = '',
    required this.exercises,
    required this.createdAt,
    this.isPublic = false,
    this.uses = 0,
    this.imageUrl,
    this.tags = const [],
  });

  factory RoutineModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    List<ExerciseModel> exercisesList = [];
    
    if (data['exercises'] != null) {
      exercisesList = (data['exercises'] as List)
          .map((e) => ExerciseModel.fromMap(e))
          .toList();
    }

    return RoutineModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      exercises: exercisesList,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isPublic: data['isPublic'] ?? false,
      uses: data['uses'] ?? 0,
      imageUrl: data['imageUrl'],
      tags: data['tags'] != null ? List<String>.from(data['tags']) : [],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'name': name,
      'description': description,
      'exercises': exercises.map((e) => e.toMap()).toList(),
      'createdAt': Timestamp.fromDate(createdAt),
      'isPublic': isPublic,
      'uses': uses,
      'imageUrl': imageUrl,
      'tags': tags,
    };
  }

  RoutineModel copyWith({
    String? id,
    String? userId,
    String? name,
    String? description,
    List<ExerciseModel>? exercises,
    DateTime? createdAt,
    bool? isPublic,
    int? uses,
    String? imageUrl,
    List<String>? tags,
  }) {
    return RoutineModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      description: description ?? this.description,
      exercises: exercises ?? this.exercises,
      createdAt: createdAt ?? this.createdAt,
      isPublic: isPublic ?? this.isPublic,
      uses: uses ?? this.uses,
      imageUrl: imageUrl ?? this.imageUrl,
      tags: tags ?? this.tags,
    );
  }
}