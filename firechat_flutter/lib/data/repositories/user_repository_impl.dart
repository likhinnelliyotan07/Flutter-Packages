import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/firebase_firestore_datasource.dart';
import '../datasources/firebase_storage_datasource.dart';

class UserRepositoryImpl implements UserRepository {
  final FirebaseFirestoreDataSource firestoreDataSource;
  final FirebaseStorageDataSource storageDataSource;

  UserRepositoryImpl({
    required this.firestoreDataSource,
    required this.storageDataSource,
  });

  @override
  Future<UserEntity?> getUser(String uid) async {
    return firestoreDataSource.getUser(uid);
  }
  @override
  Future<UserEntity> createUser(String uid, Map<String, dynamic> data) async {
    return firestoreDataSource.createUser(uid, data);
  }

  @override
  Future<List<UserEntity>> searchUsers(String query) {
    return firestoreDataSource.searchUsers(query);
  }

  @override
  Future<void> updateUser(UserEntity user) {
    return firestoreDataSource.updateUser(user);
  }

  @override
  Future<void> uploadProfilePhoto(String uid, String filePath) async {
    final url = await storageDataSource.uploadImage(filePath, 'profile_photos');
    final user = await getUser(uid);
    await updateUser((user as dynamic).copyWith(photoUrl: url) as UserEntity);
  }

  @override
  Future<void> uploadCoverPhoto(String uid, String filePath) async {
    await storageDataSource.uploadImage(filePath, 'cover_photos');
    // Assuming we add coverPhotoUrl to UserEntity
    // For now, we'll skip this or add it to a custom field
  }

  @override
  Future<List<UserEntity>> getFriends(String uid) async {
    final user = await getUser(uid);
    if (user == null) {
      return [];
    }
    final friends = <UserEntity>[];
    for (final friendUid in user.friends) {
      try {
        final friend = await getUser(friendUid);
        if (friend == null) {
          continue;
        }
        friends.add(friend);
      } catch (e) {
        // Friend not found, skip
      }
    }
    return friends;
  }

  @override
  Future<void> sendFriendRequest(String fromUid, String toUid) {
    return firestoreDataSource.sendFriendRequest(fromUid, toUid);
  }

  @override
  Future<void> acceptFriendRequest(String uid, String friendUid) {
    return firestoreDataSource.acceptFriendRequest(uid, friendUid);
  }

  @override
  Future<void> rejectFriendRequest(String uid, String friendUid) {
    return firestoreDataSource.rejectFriendRequest(uid, friendUid);
  }

  @override
  Future<void> removeFriend(String uid, String friendUid) {
    return firestoreDataSource.removeFriend(uid, friendUid);
  }

  @override
  Stream<UserEntity> getUserStream(String uid) {
    return firestoreDataSource.getUserStream(uid);
  }
}
