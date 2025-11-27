import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/firebase_auth_remote_datasource.dart';
import '../datasources/firebase_firestore_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthRemoteDataSource authDataSource;
  final FirebaseFirestoreDataSource firestoreDataSource;

  AuthRepositoryImpl({
    required this.authDataSource,
    required this.firestoreDataSource,
  });

  @override
  Future<UserEntity?> getCurrentUser() async {
    final user = await authDataSource.getCurrentUser();
    if (user != null) {
      try {
        return await firestoreDataSource.getUser(user.uid);
      } catch (e) {
        // User doesn't exist in Firestore yet, return auth user
        return user;
      }
    }
    return null;
  }

  @override
  Future<UserEntity> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    final user = await authDataSource.signInWithEmailAndPassword(
      email,
      password,
    );
    // Ensure user exists in Firestore
    try {
      await firestoreDataSource.getUser(user.uid);
    } catch (e) {
      // Create user in Firestore if doesn't exist
      await firestoreDataSource.updateUser(user);
    }
    return user;
  }

  @override
  Future<UserEntity> signUpWithEmailAndPassword(
    String email,
    String password,
    String displayName,
  ) async {
    final user = await authDataSource.signUpWithEmailAndPassword(
      email,
      password,
      displayName,
    );
    // Create user in Firestore
    await firestoreDataSource.updateUser(user);
    return user;
  }

  @override
  Future<UserEntity> signInWithGoogle() async {
    final user = await authDataSource.signInWithGoogle();
    // Ensure user exists in Firestore
    try {
      final userData = await firestoreDataSource.getUser(user.uid);
      if (userData == null) {
        throw Exception('User not found');
      }
      return userData;
    } catch (e) {
      // Create user in Firestore if doesn't exist
      await firestoreDataSource.updateUser(user);
      return user;
    }
  }

  @override
  Future<UserEntity> signInWithApple() async {
    final user = await authDataSource.signInWithApple();
    // Ensure user exists in Firestore
    try {
      final userData = await firestoreDataSource.getUser(user.uid);
      if (userData == null) {
        throw Exception('User not found');
      }
      return user;
    } catch (e) {
      // Create user in Firestore if doesn't exist
      await firestoreDataSource.updateUser(user);
      return user;
    }
  }

  @override
  Future<void> signOut() async {
    await authDataSource.signOut();
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await authDataSource.sendPasswordResetEmail(email);
  }

  @override
  Stream<UserEntity?> get authStateChanges {
    return authDataSource.authStateChanges.asyncMap((user) async {
      if (user == null) return null;
      try {
        return await firestoreDataSource.getUser(user.uid);
      } catch (e) {
        return null;
      }
    });
  }
}
