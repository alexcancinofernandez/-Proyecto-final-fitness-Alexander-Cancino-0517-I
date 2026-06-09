import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String email;
  final String displayName;
  final String? photoURL;
  final DateTime createdAt;
  final UserStats stats;
  final UserPreferences preferences;

  UserModel({
    required this.uid,
    required this.email,
    required this.displayName,
    this.photoURL,
    required this.createdAt,
    required this.stats,
    required this.preferences,
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      email: data['email'] ?? '',
      displayName: data['displayName'] ?? '',
      photoURL: data['photoURL'],
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      stats: UserStats.fromMap(data['stats'] ?? {}),
      preferences: UserPreferences.fromMap(data['preferences'] ?? {}),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'displayName': displayName,
      'photoURL': photoURL,
      'createdAt': Timestamp.fromDate(createdAt),
      'stats': stats.toMap(),
      'preferences': preferences.toMap(),
    };
  }

  UserModel copyWith({
    String? uid,
    String? email,
    String? displayName,
    String? photoURL,
    DateTime? createdAt,
    UserStats? stats,
    UserPreferences? preferences,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoURL: photoURL ?? this.photoURL,
      createdAt: createdAt ?? this.createdAt,
      stats: stats ?? this.stats,
      preferences: preferences ?? this.preferences,
    );
  }
}

class UserStats {
  final int totalWorkouts;
  final int followers;
  final int following;
  final double hoursThisWeek;
  final int records;
  final double totalVolume;

  UserStats({
    this.totalWorkouts = 0,
    this.followers = 0,
    this.following = 0,
    this.hoursThisWeek = 0,
    this.records = 0,
    this.totalVolume = 0,
  });

  factory UserStats.fromMap(Map<String, dynamic> map) {
    return UserStats(
      totalWorkouts: map['totalWorkouts'] ?? 0,
      followers: map['followers'] ?? 0,
      following: map['following'] ?? 0,
      hoursThisWeek: (map['hoursThisWeek'] ?? 0).toDouble(),
      records: map['records'] ?? 0,
      totalVolume: (map['totalVolume'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'totalWorkouts': totalWorkouts,
      'followers': followers,
      'following': following,
      'hoursThisWeek': hoursThisWeek,
      'records': records,
      'totalVolume': totalVolume,
    };
  }

  UserStats copyWith({
    int? totalWorkouts,
    int? followers,
    int? following,
    double? hoursThisWeek,
    int? records,
    double? totalVolume,
  }) {
    return UserStats(
      totalWorkouts: totalWorkouts ?? this.totalWorkouts,
      followers: followers ?? this.followers,
      following: following ?? this.following,
      hoursThisWeek: hoursThisWeek ?? this.hoursThisWeek,
      records: records ?? this.records,
      totalVolume: totalVolume ?? this.totalVolume,
    );
  }
}

class UserPreferences {
  final String units; // 'kg' o 'lbs'
  final String language; // 'es' o 'en'
  final bool notifications;
  final bool darkMode;

  UserPreferences({
    this.units = 'kg',
    this.language = 'es',
    this.notifications = true,
    this.darkMode = true,
  });

  factory UserPreferences.fromMap(Map<String, dynamic> map) {
    return UserPreferences(
      units: map['units'] ?? 'kg',
      language: map['language'] ?? 'es',
      notifications: map['notifications'] ?? true,
      darkMode: map['darkMode'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'units': units,
      'language': language,
      'notifications': notifications,
      'darkMode': darkMode,
    };
  }

  UserPreferences copyWith({
    String? units,
    String? language,
    bool? notifications,
    bool? darkMode,
  }) {
    return UserPreferences(
      units: units ?? this.units,
      language: language ?? this.language,
      notifications: notifications ?? this.notifications,
      darkMode: darkMode ?? this.darkMode,
    );
  }
}