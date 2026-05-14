/// Unified interface for Firebase services in Flutter Buddy.
class BuddyFirebase {
  static BuddyAuthProvider? auth;
  static BuddyFirestoreProvider? firestore;

  /// Initializes Firebase wrappers with custom providers.
  static void initialize({
    BuddyAuthProvider? authProvider,
    BuddyFirestoreProvider? firestoreProvider,
  }) {
    auth = authProvider;
    firestore = firestoreProvider;
  }
}

/// Abstract class for Firebase Auth operations.
abstract class BuddyAuthProvider {
  Future<dynamic> signIn(String email, String password);
  Future<void> signOut();
  dynamic get currentUser;
}

/// Abstract class for Firestore operations.
abstract class BuddyFirestoreProvider {
  Future<void> setDoc(String collection, String id, Map<String, dynamic> data);
  Future<Map<String, dynamic>?> getDoc(String collection, String id);
  Future<List<Map<String, dynamic>>> getCollection(String collection);
}
