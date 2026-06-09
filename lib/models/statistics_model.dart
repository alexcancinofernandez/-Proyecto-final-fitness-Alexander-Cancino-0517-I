import 'package:cloud_firestore/cloud_firestore.dart';

class StatisticsModel {
  final String userId;
  final DateTime periodStart;
  final DateTime periodEnd;
  final int totalWorkouts;
  final int totalMinutes;
  final double totalVolume;
  final double totalWeight;
  final int totalSets;
  final int totalReps;
  final Map<String, int> muscleGroupDistribution;
  final List<WeeklyStat> weeklyStats;
  final List<MonthlyStat> monthlyStats;
  final PersonalRecords personalRecords;

  StatisticsModel({
    required this.userId,
    required this.periodStart,
    required this.periodEnd,
    this.totalWorkouts = 0,
    this.totalMinutes = 0,
    this.totalVolume = 0,
    this.totalWeight = 0,
    this.totalSets = 0,
    this.totalReps = 0,
    this.muscleGroupDistribution = const {},
    this.weeklyStats = const [],
    this.monthlyStats = const [],
    required this.personalRecords,
  });

  factory StatisticsModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return StatisticsModel(
      userId: data['userId'] ?? '',
      periodStart: (data['periodStart'] as Timestamp?)?.toDate() ?? DateTime.now(),
      periodEnd: (data['periodEnd'] as Timestamp?)?.toDate() ?? DateTime.now(),
      totalWorkouts: data['totalWorkouts'] ?? 0,
      totalMinutes: data['totalMinutes'] ?? 0,
      totalVolume: (data['totalVolume'] ?? 0).toDouble(),
      totalWeight: (data['totalWeight'] ?? 0).toDouble(),
      totalSets: data['totalSets'] ?? 0,
      totalReps: data['totalReps'] ?? 0,
      muscleGroupDistribution: Map<String, int>.from(data['muscleGroupDistribution'] ?? {}),
      weeklyStats: (data['weeklyStats'] as List?)
              ?.map((e) => WeeklyStat.fromMap(e))
              .toList() ??
          [],
      monthlyStats: (data['monthlyStats'] as List?)
              ?.map((e) => MonthlyStat.fromMap(e))
              .toList() ??
          [],
      personalRecords: PersonalRecords.fromMap(data['personalRecords'] ?? {}),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'periodStart': Timestamp.fromDate(periodStart),
      'periodEnd': Timestamp.fromDate(periodEnd),
      'totalWorkouts': totalWorkouts,
      'totalMinutes': totalMinutes,
      'totalVolume': totalVolume,
      'totalWeight': totalWeight,
      'totalSets': totalSets,
      'totalReps': totalReps,
      'muscleGroupDistribution': muscleGroupDistribution,
      'weeklyStats': weeklyStats.map((e) => e.toMap()).toList(),
      'monthlyStats': monthlyStats.map((e) => e.toMap()).toList(),
      'personalRecords': personalRecords.toMap(),
    };
  }

  // Calcular promedio de volumen por workout
  double get averageVolumePerWorkout {
    if (totalWorkouts == 0) return 0;
    return totalVolume / totalWorkouts;
  }

  // Calcular promedio de duración por workout
  double get averageDurationPerWorkout {
    if (totalWorkouts == 0) return 0;
    return totalMinutes / totalWorkouts;
  }

  // Calcular horas totales
  double get totalHours => totalMinutes / 60;

  // Calcular progreso semanal
  double get weeklyProgress {
    if (weeklyStats.length < 2) return 0;
    final lastWeek = weeklyStats.last.volume;
    final previousWeek = weeklyStats[weeklyStats.length - 2].volume;
    if (previousWeek == 0) return 0;
    return ((lastWeek - previousWeek) / previousWeek) * 100;
  }
}

class WeeklyStat {
  final DateTime date;
  final int workouts;
  final double volume;
  final int minutes;

  WeeklyStat({
    required this.date,
    this.workouts = 0,
    this.volume = 0,
    this.minutes = 0,
  });

  factory WeeklyStat.fromMap(Map<String, dynamic> map) {
    return WeeklyStat(
      date: (map['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      workouts: map['workouts'] ?? 0,
      volume: (map['volume'] ?? 0).toDouble(),
      minutes: map['minutes'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'date': Timestamp.fromDate(date),
      'workouts': workouts,
      'volume': volume,
      'minutes': minutes,
    };
  }
}

class MonthlyStat {
  final DateTime month;
  final int workouts;
  final double volume;
  final int minutes;
  final double weight;

  MonthlyStat({
    required this.month,
    this.workouts = 0,
    this.volume = 0,
    this.minutes = 0,
    this.weight = 0,
  });

  factory MonthlyStat.fromMap(Map<String, dynamic> map) {
    return MonthlyStat(
      month: (map['month'] as Timestamp?)?.toDate() ?? DateTime.now(),
      workouts: map['workouts'] ?? 0,
      volume: (map['volume'] ?? 0).toDouble(),
      minutes: map['minutes'] ?? 0,
      weight: (map['weight'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'month': Timestamp.fromDate(month),
      'workouts': workouts,
      'volume': volume,
      'minutes': minutes,
      'weight': weight,
    };
  }
}

class PersonalRecords {
  final double maxBenchPress;
  final double maxSquat;
  final double maxDeadlift;
  final double maxOverheadPress;
  final double maxBarbellRow;
  final int longestWorkout;
  final double highestVolume;

  PersonalRecords({
    this.maxBenchPress = 0,
    this.maxSquat = 0,
    this.maxDeadlift = 0,
    this.maxOverheadPress = 0,
    this.maxBarbellRow = 0,
    this.longestWorkout = 0,
    this.highestVolume = 0,
  });

  factory PersonalRecords.fromMap(Map<String, dynamic> map) {
    return PersonalRecords(
      maxBenchPress: (map['maxBenchPress'] ?? 0).toDouble(),
      maxSquat: (map['maxSquat'] ?? 0).toDouble(),
      maxDeadlift: (map['maxDeadlift'] ?? 0).toDouble(),
      maxOverheadPress: (map['maxOverheadPress'] ?? 0).toDouble(),
      maxBarbellRow: (map['maxBarbellRow'] ?? 0).toDouble(),
      longestWorkout: map['longestWorkout'] ?? 0,
      highestVolume: (map['highestVolume'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'maxBenchPress': maxBenchPress,
      'maxSquat': maxSquat,
      'maxDeadlift': maxDeadlift,
      'maxOverheadPress': maxOverheadPress,
      'maxBarbellRow': maxBarbellRow,
      'longestWorkout': longestWorkout,
      'highestVolume': highestVolume,
    };
  }

  int get totalRecords {
    int count = 0;
    if (maxBenchPress > 0) count++;
    if (maxSquat > 0) count++;
    if (maxDeadlift > 0) count++;
    if (maxOverheadPress > 0) count++;
    if (maxBarbellRow > 0) count++;
    if (longestWorkout > 0) count++;
    if (highestVolume > 0) count++;
    return count;
  }
}