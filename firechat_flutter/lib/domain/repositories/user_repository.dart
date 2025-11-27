import '../entities/user_entity.dart';

abstract class UserRepository {
  Future<UserEntity?> getUser(String uid);
  Future<UserEntity> createUser(String uid,Map<String,dynamic> data);
  Future<List<UserEntity>> searchUsers(String query);
  Future<void> updateUser(UserEntity user);
  Future<void> uploadProfilePhoto(String uid, String filePath);
  Future<void> uploadCoverPhoto(String uid, String filePath);
  Future<List<UserEntity>> getFriends(String uid);
  Future<void> sendFriendRequest(String fromUid, String toUid);
  Future<void> acceptFriendRequest(String uid, String friendUid);
  Future<void> rejectFriendRequest(String uid, String friendUid);
  Future<void> removeFriend(String uid, String friendUid);
  Stream<UserEntity> getUserStream(String uid);
}
