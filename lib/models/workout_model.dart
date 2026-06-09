import 'package:cloud_firestore/cloud_firestore.dart';
import 'exercise_model.dart';

class WorkoutModel {
  final String id;
  final String userId;
  final String name;
  final String? routineId;
  final DateTime date;
  final int duration; // en minutos
  final double volume; // en kg
  final List<ExerciseModel> exercises;
  final bool isPublic;
  final int likes;
  final int comments;
  final String? imageUrl;

  WorkoutModel({
    required this.id,
    required this.userId,
    required this.name,
    this.routineId,
    required this.date,
    required this.duration,
    required this.volume,
    required this.exercises,
    this.isPublic = false,
    this.likes = 0,
    this.comments = 0,
    this.imageUrl,
  });

  factory WorkoutModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    List<ExerciseModel> exercisesList = [];
    
    if (data['exercises'] != null) {
      exercisesList = (data['exercises'] as List)
          .map((e) => ExerciseModel.fromMap(e))
          .toList();
    }

    return WorkoutModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      name: data['name'] ?? '',
      routineId: data['routineId'],
      date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      duration: data['duration'] ?? 0,
      volume: (data['volume'] ?? 0).toDouble(),
      exercises: exercisesList,
      isPublic: data['isPublic'] ?? false,
      likes: data['likes'] ?? 0,
      comments: data['comments'] ?? 0,
      imageUrl: data['imageUrl'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'name': name,
      'routineId': routineId,
      'date': Timestamp.fromDate(date),
      'duration': duration,
      'volume': volume,
      'exercises': exercises.map((e) => e.toMap()).toList(),
      'isPublic': isPublic,
      'likes': likes,
      'comments': comments,
      'imageUrl': imageUrl,
    };
  }

  WorkoutModel copyWith({
    String? id,
    String? userId,
    String? name,
    String? routineId,
    DateTime? date,
    int? duration,
    double? volume,
    List<ExerciseModel>? exercises,
    bool? isPublic,
    int? likes,
    int? comments,
    String? imageUrl,
  }) {
    return WorkoutModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      routineId: routineId ?? this.routineId,
      date: date ?? this.date,
      duration: duration ?? this.duration,
      volume: volume ?? this.volume,
      exercises: exercises ?? this.exercises,
      isPublic: isPublic ?? this.isPublic,
      likes: likes ?? this.likes,
      comments: comments ?? this.comments,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}