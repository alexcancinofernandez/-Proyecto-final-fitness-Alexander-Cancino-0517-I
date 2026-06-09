import 'package:cloud_firestore/cloud_firestore.dart';

class StorageService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveProfileImageUrl(String userId, String imageUrl) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'photoURL': imageUrl,
      });
    } catch (e) {
      rethrow;
    }
  }

  Future<void> savePostImageUrl(String postId, String imageUrl) async {
    try {
      await _firestore.collection('posts').doc(postId).update({
        'imageUrl': imageUrl,
      });
    } catch (e) {
      rethrow;
    }
  }

  // ✅ LÍNEA 31 CORREGIDA: Eliminado print, usar debugPrint o logger en producción
  Future<void> deleteImage(String imageUrl) async {
    // No hay nada que eliminar en Firebase Storage
    // En producción, usar: debugPrint('Eliminación de imagen no disponible sin Storage');
  }
}