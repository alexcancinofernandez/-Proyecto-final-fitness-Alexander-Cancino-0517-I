import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/workout_model.dart';
import '../models/routine_model.dart';
import '../models/post_model.dart';
import '../models/user_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ==================== WORKOUTS ====================
  
  // Crear workout
  Future<String> createWorkout(WorkoutModel workout) async {
    try {
      DocumentReference docRef = await _firestore.collection('workouts').add(
        workout.toFirestore(),
      );
      return docRef.id;
    } catch (e) {
      rethrow;
    }
  }

  // Actualizar workout
  Future<void> updateWorkout(String workoutId, Map<String, dynamic> data) async {
    try {
      await _firestore.collection('workouts').doc(workoutId).update(data);
    } catch (e) {
      rethrow;
    }
  }

  // Eliminar workout
  Future<void> deleteWorkout(String workoutId) async {
    try {
      await _firestore.collection('workouts').doc(workoutId).delete();
    } catch (e) {
      rethrow;
    }
  }

  // Obtener workout por ID
  Future<WorkoutModel?> getWorkout(String workoutId) async {
    try {
      DocumentSnapshot doc = await _firestore.collection('workouts').doc(workoutId).get();
      if (doc.exists) {
        return WorkoutModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  // Obtener workouts de un usuario
  Stream<List<WorkoutModel>> getUserWorkouts(String userId) {
    return _firestore
        .collection('workouts')
        .where('userId', isEqualTo: userId)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => WorkoutModel.fromFirestore(doc))
            .toList());
  }

  // Obtener workouts públicos
  Stream<List<WorkoutModel>> getPublicWorkouts() {
    return _firestore
        .collection('workouts')
        .where('isPublic', isEqualTo: true)
        .orderBy('date', descending: true)
        .limit(20)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => WorkoutModel.fromFirestore(doc))
            .toList());
  }

  // ==================== ROUTINES ====================
  
  // Crear rutina
  Future<String> createRoutine(RoutineModel routine) async {
    try {
      DocumentReference docRef = await _firestore.collection('routines').add(
        routine.toFirestore(),
      );
      return docRef.id;
    } catch (e) {
      rethrow;
    }
  }

  // Actualizar rutina
  Future<void> updateRoutine(String routineId, Map<String, dynamic> data) async {
    try {
      await _firestore.collection('routines').doc(routineId).update(data);
    } catch (e) {
      rethrow;
    }
  }

  // Eliminar rutina
  Future<void> deleteRoutine(String routineId) async {
    try {
      await _firestore.collection('routines').doc(routineId).delete();
    } catch (e) {
      rethrow;
    }
  }

  // Obtener rutina por ID
  Future<RoutineModel?> getRoutine(String routineId) async {
    try {
      DocumentSnapshot doc = await _firestore.collection('routines').doc(routineId).get();
      if (doc.exists) {
        return RoutineModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  // Obtener rutinas de un usuario
  Stream<List<RoutineModel>> getUserRoutines(String userId) {
    return _firestore
        .collection('routines')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => RoutineModel.fromFirestore(doc))
            .toList());
  }

  // Obtener rutinas públicas
  Stream<List<RoutineModel>> getPublicRoutines() {
    return _firestore
        .collection('routines')
        .where('isPublic', isEqualTo: true)
        .orderBy('uses', descending: true)
        .limit(20)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => RoutineModel.fromFirestore(doc))
            .toList());
  }

  // ==================== POSTS ====================
  
  // Crear post
  Future<String> createPost(PostModel post) async {
    try {
      DocumentReference docRef = await _firestore.collection('posts').add(
        post.toFirestore(),
      );
      return docRef.id;
    } catch (e) {
      rethrow;
    }
  }

  // Actualizar post
  Future<void> updatePost(String postId, Map<String, dynamic> data) async {
    try {
      await _firestore.collection('posts').doc(postId).update(data);
    } catch (e) {
      rethrow;
    }
  }

  // Eliminar post
  Future<void> deletePost(String postId) async {
    try {
      await _firestore.collection('posts').doc(postId).delete();
    } catch (e) {
      rethrow;
    }
  }

  // Obtener posts del feed
  Stream<List<PostModel>> getFeedPosts() {
    return _firestore
        .collection('posts')
        .orderBy('createdAt', descending: true)
        .limit(20)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => PostModel.fromFirestore(doc))
            .toList());
  }

  // Dar like a un post
  Future<void> likePost(String postId, String userId) async {
    try {
      await _firestore.collection('posts').doc(postId).update({
        'likes': FieldValue.arrayUnion([userId]),
      });
    } catch (e) {
      rethrow;
    }
  }

  // Quitar like de un post
  Future<void> unlikePost(String postId, String userId) async {
    try {
      await _firestore.collection('posts').doc(postId).update({
        'likes': FieldValue.arrayRemove([userId]),
      });
    } catch (e) {
      rethrow;
    }
  }

  // ==================== USERS ====================
  Future<UserModel?> getUserData(String uid) async {
      try {
        DocumentSnapshot doc = await _firestore.collection('users').doc(uid).get();
        if (doc.exists) {
          return UserModel.fromFirestore(doc);
        }
        return null;
      } catch (e) {
        rethrow;
      }
    }
  
  // Actualizar estadísticas de usuario
  Future<void> updateUserStats(String userId, Map<String, dynamic> stats) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'stats': stats,
      });
    } catch (e) {
      rethrow;
    }
  }

  // Seguir a un usuario
  Future<void> followUser(String followerId, String followingId) async {
    try {
      // Agregar a following del follower
      await _firestore.collection('users').doc(followerId).update({
        'stats.following': FieldValue.increment(1),
      });

      // Agregar a followers del following
      await _firestore.collection('users').doc(followingId).update({
        'stats.followers': FieldValue.increment(1),
      });
    } catch (e) {
      rethrow;
    }
  }

  // Dejar de seguir a un usuario
  Future<void> unfollowUser(String followerId, String followingId) async {
    try {
      await _firestore.collection('users').doc(followerId).update({
        'stats.following': FieldValue.increment(-1),
      });

      await _firestore.collection('users').doc(followingId).update({
        'stats.followers': FieldValue.increment(-1),
      });
    } catch (e) {
      rethrow;
    }
  }
}