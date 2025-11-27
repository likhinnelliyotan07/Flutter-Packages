import '../../domain/entities/chat_entity.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/firebase_firestore_datasource.dart';

class ChatRepositoryImpl implements ChatRepository {
  final FirebaseFirestoreDataSource firestoreDataSource;

  ChatRepositoryImpl({required this.firestoreDataSource});

  @override
  Future<List<ChatEntity>> getChats(String userId) {
    return firestoreDataSource.getChats(userId);
  }

  @override
  Future<ChatEntity> getChat(String chatId) {
    return firestoreDataSource.getChat(chatId);
  }

  @override
  Future<ChatEntity> createChat(List<String> participants, {String? name}) {
    return firestoreDataSource.createChat(participants, name: name);
  }

  @override
  Future<void> deleteChat(String chatId) {
    return firestoreDataSource.deleteChat(chatId);
  }

  @override
  Future<List<MessageEntity>> getMessages(String chatId, {int? limit}) {
    return firestoreDataSource.getMessages(chatId, limit: limit);
  }

  @override
  Future<MessageEntity> sendMessage(MessageEntity message) {
    return firestoreDataSource.sendMessage(message);
  }

  @override
  Future<void> deleteMessage(String messageId) {
    return firestoreDataSource.deleteMessage(messageId);
  }

  @override
  Future<void> markAsRead(String chatId, String userId) {
    return firestoreDataSource.markAsRead(chatId, userId);
  }

  @override
  Future<void> updateTypingStatus(String chatId, String userId, bool isTyping) {
    return firestoreDataSource.updateTypingStatus(chatId, userId, isTyping);
  }

  @override
  Stream<List<ChatEntity>> getChatsStream(String userId) {
    return firestoreDataSource.getChatsStream(userId);
  }

  @override
  Stream<List<MessageEntity>> getMessagesStream(String chatId) {
    return firestoreDataSource.getMessagesStream(chatId);
  }

  @override
  Stream<bool> getTypingStatusStream(String chatId, String userId) {
    return firestoreDataSource.getTypingStatusStream(chatId, userId);
  }
}
