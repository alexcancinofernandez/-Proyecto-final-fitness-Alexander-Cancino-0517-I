class ExerciseModel {
  final String name;
  final int sets;
  final int reps;
  final double weight; // en kg
  final String? notes;
  final String? muscleGroup;
  final String? equipment;

  ExerciseModel({
    required this.name,
    required this.sets,
    required this.reps,
    required this.weight,
    this.notes,
    this.muscleGroup,
    this.equipment,
  });

  factory ExerciseModel.fromMap(Map<String, dynamic> map) {
    return ExerciseModel(
      name: map['name'] ?? '',
      sets: map['sets'] ?? 0,
      reps: map['reps'] ?? 0,
      weight: (map['weight'] ?? 0).toDouble(),
      notes: map['notes'],
      muscleGroup: map['muscleGroup'],
      equipment: map['equipment'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'sets': sets,
      'reps': reps,
      'weight': weight,
      'notes': notes,
      'muscleGroup': muscleGroup,
      'equipment': equipment,
    };
  }

  ExerciseModel copyWith({
    String? name,
    int? sets,
    int? reps,
    double? weight,
    String? notes,
    String? muscleGroup,
    String? equipment,
  }) {
    return ExerciseModel(
      name: name ?? this.name,
      sets: sets ?? this.sets,
      reps: reps ?? this.reps,
      weight: weight ?? this.weight,
      notes: notes ?? this.notes,
      muscleGroup: muscleGroup ?? this.muscleGroup,
      equipment: equipment ?? this.equipment,
    );
  }

  double get totalVolume => sets * reps * weight;
}