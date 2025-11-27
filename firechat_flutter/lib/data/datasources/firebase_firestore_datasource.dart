import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/entities/chat_entity.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/entities/story_entity.dart';
import '../models/user_model.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';
import '../models/story_model.dart';

abstract class FirebaseFirestoreDataSource {
  // User operations
  Future<UserEntity?> getUser(String uid);
  Future<List<UserEntity>> searchUsers(String query);
  Future<void> updateUser(UserEntity user);
  Stream<UserEntity> getUserStream(String uid);

  // Friend operations
  Future<void> sendFriendRequest(String fromUid, String toUid);
  Future<void> acceptFriendRequest(String uid, String friendUid);
  Future<void> rejectFriendRequest(String uid, String friendUid);
  Future<void> removeFriend(String uid, String friendUid);

  // Chat operations
  Future<List<ChatEntity>> getChats(String userId);
  Future<ChatEntity> getChat(String chatId);
  Future<ChatEntity> createChat(List<String> participants, {String? name});
  Future<void> deleteChat(String chatId);
  Stream<List<ChatEntity>> getChatsStream(String userId);

  // Message operations
  Future<List<MessageEntity>> getMessages(String chatId, {int? limit});
  Future<MessageEntity> sendMessage(MessageEntity message);
  Future<void> deleteMessage(String messageId);
  Future<void> markAsRead(String chatId, String userId);
  Future<void> updateTypingStatus(String chatId, String userId, bool isTyping);
  Stream<List<MessageEntity>> getMessagesStream(String chatId);
  Stream<bool> getTypingStatusStream(String chatId, String userId);

  // Story operations
  Future<List<StoryEntity>> getStories(String userId);
  Future<List<StoryEntity>> getFriendsStories(String userId);
  Future<StoryEntity> createStory(
    String userId,
    String mediaUrl,
    StoryType type, {
    String? caption,
  });
  Future<void> deleteStory(String storyId);
  Future<void> viewStory(String storyId, String userId);
  Stream<List<StoryEntity>> getStoriesStream(String userId);

  Future<UserEntity> createUser(String uid, Map<String, dynamic> data);
}

class FirebaseFirestoreDataSourceImpl implements FirebaseFirestoreDataSource {
  final FirebaseFirestore firestore;

  FirebaseFirestoreDataSourceImpl({required this.firestore});

  // User operations
  @override
  Future<UserEntity?> getUser(String uid) async {
    final doc = await firestore.collection('users').doc(uid).get();
    if (!doc.exists) {
      return null;
    }
    return UserModel.fromJson(doc.data()!..['uid'] = uid);
  }

  @override
  Future<List<UserEntity>> searchUsers(String query) async {
    final snapshot = await firestore
        .collection('users')
        .where('displayName', isGreaterThanOrEqualTo: query)
        .where('displayName', isLessThanOrEqualTo: '$query\uf8ff')
        .limit(20)
        .get();
    return snapshot.docs
        .map((doc) => UserModel.fromJson(doc.data()..['uid'] = doc.id))
        .toList();
  }

  @override
  Future<void> updateUser(UserEntity user) async {
    final UserModel userModel = user.toUserModel();
    log('userModel: ${userModel.toJson()}');
    await firestore
        .collection('users')
        .doc(user.uid)
        .update(userModel.toJson());
  }

  @override
  Future<UserEntity> createUser(String uid, Map<String, dynamic> data) async {
    final doc = await firestore.collection('users').doc(uid).set(data);
    return UserModel.fromJson(data..['uid'] = uid);
  }

  @override
  Stream<UserEntity> getUserStream(String uid) {
    return firestore
        .collection('users')
        .doc(uid)
        .snapshots()
        .map((doc) => UserModel.fromJson(doc.data()!..['uid'] = doc.id));
  }

  // Friend operations
  @override
  Future<void> sendFriendRequest(String fromUid, String toUid) async {
    final batch = firestore.batch();
    batch.update(firestore.collection('users').doc(toUid), {
      'friendRequests': FieldValue.arrayUnion([fromUid]),
    });
    await batch.commit();
  }

  @override
  Future<void> acceptFriendRequest(String uid, String friendUid) async {
    final batch = firestore.batch();
    batch.update(firestore.collection('users').doc(uid), {
      'friends': FieldValue.arrayUnion([friendUid]),
      'friendRequests': FieldValue.arrayRemove([friendUid]),
    });
    batch.update(firestore.collection('users').doc(friendUid), {
      'friends': FieldValue.arrayUnion([uid]),
    });
    await batch.commit();
  }

  @override
  Future<void> rejectFriendRequest(String uid, String friendUid) async {
    await firestore.collection('users').doc(uid).update({
      'friendRequests': FieldValue.arrayRemove([friendUid]),
    });
  }

  @override
  Future<void> removeFriend(String uid, String friendUid) async {
    final batch = firestore.batch();
    batch.update(firestore.collection('users').doc(uid), {
      'friends': FieldValue.arrayRemove([friendUid]),
    });
    batch.update(firestore.collection('users').doc(friendUid), {
      'friends': FieldValue.arrayRemove([uid]),
    });
    await batch.commit();
  }

  // Chat operations
  @override
  Future<List<ChatEntity>> getChats(String userId) async {
    final snapshot = await firestore
        .collection('chats')
        .where('participants', arrayContains: userId)
        .orderBy('updatedAt', descending: true)
        .get();
    return snapshot.docs
        .map((doc) => ChatModel.fromJson(doc.data()..['id'] = doc.id))
        .toList();
  }

  @override
  Future<ChatEntity> getChat(String chatId) async {
    final doc = await firestore.collection('chats').doc(chatId).get();
    if (!doc.exists) {
      throw Exception('Chat not found');
    }
    return ChatModel.fromJson(doc.data()!..['id'] = doc.id);
  }

  @override
  Future<ChatEntity> createChat(
    List<String> participants, {
    String? name,
  }) async {
    final chatRef = firestore.collection('chats').doc();
    final now = DateTime.now();
    final chat = ChatModel(
      id: chatRef.id,
      name: name,
      participants: participants,
      isGroup: participants.length > 2 || name != null,
      createdAt: now,
      updatedAt: now,
    );
    await chatRef.set(chat.toJson());
    return chat;
  }

  @override
  Future<void> deleteChat(String chatId) async {
    await firestore.collection('chats').doc(chatId).delete();
  }

  @override
  Stream<List<ChatEntity>> getChatsStream(String userId) {
    return firestore
        .collection('chats')
        .where('participants', arrayContains: userId)
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => ChatModel.fromJson(doc.data()..['id'] = doc.id))
              .toList(),
        );
  }

  // Message operations
  @override
  Future<List<MessageEntity>> getMessages(
    String chatId, {
    int? limit = 50,
  }) async {
    final snapshot = await firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .limit(limit!)
        .get();
    return snapshot.docs
        .map((doc) => MessageModel.fromJson(doc.data()..['id'] = doc.id))
        .toList()
        .reversed
        .toList();
  }

  @override
  Future<MessageEntity> sendMessage(MessageEntity message) async {
    final messageRef = firestore
        .collection('chats')
        .doc(message.chatId)
        .collection('messages')
        .doc();
    final messageModel = MessageModel(
      id: messageRef.id,
      chatId: message.chatId,
      senderId: message.senderId,
      receiverId: message.receiverId,
      groupId: message.groupId,
      content: message.content,
      type: message.type,
      status: MessageStatus.sent,
      mediaUrl: message.mediaUrl,
      thumbnailUrl: message.thumbnailUrl,
      fileName: message.fileName,
      fileSize: message.fileSize,
      replyToMessageId: message.replyToMessageId,
      timestamp: DateTime.now(),
      isDeleted: false,
    );
    await messageRef.set(messageModel.toJson());

    // Update chat's last message
    await firestore.collection('chats').doc(message.chatId).update({
      'lastMessageId': messageRef.id,
      'lastMessage': messageModel.toJson(),
      'lastMessageTime': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    return messageModel;
  }

  @override
  Future<void> deleteMessage(String messageId) async {
    // Note: Need chatId to delete, this is simplified
    // In real implementation, you'd need to pass chatId or query for it
  }

  @override
  Future<void> markAsRead(String chatId, String userId) async {
    await firestore.collection('chats').doc(chatId).update({
      'readReceipts.$userId': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> updateTypingStatus(
    String chatId,
    String userId,
    bool isTyping,
  ) async {
    await firestore
        .collection('chats')
        .doc(chatId)
        .collection('typing')
        .doc(userId)
        .set({'isTyping': isTyping, 'timestamp': FieldValue.serverTimestamp()});
  }

  @override
  Stream<List<MessageEntity>> getMessagesStream(String chatId) {
    return firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: false)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => MessageModel.fromJson(doc.data()..['id'] = doc.id))
              .toList(),
        );
  }

  @override
  Stream<bool> getTypingStatusStream(String chatId, String userId) {
    return firestore
        .collection('chats')
        .doc(chatId)
        .collection('typing')
        .doc(userId)
        .snapshots()
        .map((doc) => doc.data()?['isTyping'] as bool? ?? false);
  }

  // Story operations
  @override
  Future<List<StoryEntity>> getStories(String userId) async {
    final snapshot = await firestore
        .collection('stories')
        .where('userId', isEqualTo: userId)
        .where('expiresAt', isGreaterThan: Timestamp.now())
        .orderBy('expiresAt')
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs
        .map((doc) => StoryModel.fromJson(doc.data()..['id'] = doc.id))
        .toList();
  }

  @override
  Future<List<StoryEntity>> getFriendsStories(String userId) async {
    // First get user's friends
    final userDoc = await firestore.collection('users').doc(userId).get();
    final friends = (userDoc.data()?['friends'] as List?)?.cast<String>() ?? [];

    if (friends.isEmpty) return [];

    final snapshot = await firestore
        .collection('stories')
        .where('userId', whereIn: friends)
        .where('expiresAt', isGreaterThan: Timestamp.now())
        .orderBy('userId')
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs
        .map((doc) => StoryModel.fromJson(doc.data()..['id'] = doc.id))
        .toList();
  }

  @override
  Future<StoryEntity> createStory(
    String userId,
    String mediaUrl,
    StoryType type, {
    String? caption,
  }) async {
    final storyRef = firestore.collection('stories').doc();
    final now = DateTime.now();
    final expiresAt = now.add(const Duration(hours: 24));
    final story = StoryModel(
      id: storyRef.id,
      userId: userId,
      type: type,
      mediaUrl: mediaUrl,
      caption: caption,
      createdAt: now,
      expiresAt: expiresAt,
    );
    await storyRef.set(story.toJson());
    return story;
  }

  @override
  Future<void> deleteStory(String storyId) async {
    await firestore.collection('stories').doc(storyId).delete();
  }

  @override
  Future<void> viewStory(String storyId, String userId) async {
    final batch = firestore.batch();
    batch.update(firestore.collection('stories').doc(storyId), {
      'viewers': FieldValue.arrayUnion([userId]),
    });
    batch.set(
      firestore
          .collection('stories')
          .doc(storyId)
          .collection('views')
          .doc(userId),
      {'userId': userId, 'viewedAt': FieldValue.serverTimestamp()},
    );
    await batch.commit();
  }

  @override
  Stream<List<StoryEntity>> getStoriesStream(String userId) {
    return firestore
        .collection('stories')
        .where('userId', isEqualTo: userId)
        .where('expiresAt', isGreaterThan: Timestamp.now())
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => StoryModel.fromJson(doc.data()..['id'] = doc.id))
              .toList(),
        );
  }
}
