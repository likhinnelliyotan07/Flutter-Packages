import '../entities/chat_entity.dart';
import '../entities/message_entity.dart';

abstract class ChatRepository {
  Future<List<ChatEntity>> getChats(String userId);
  Future<ChatEntity> getChat(String chatId);
  Future<ChatEntity> createChat(List<String> participants, {String? name});
  Future<void> deleteChat(String chatId);
  Future<List<MessageEntity>> getMessages(String chatId, {int? limit});
  Future<MessageEntity> sendMessage(MessageEntity message);
  Future<void> deleteMessage(String messageId);
  Future<void> markAsRead(String chatId, String userId);
  Future<void> updateTypingStatus(String chatId, String userId, bool isTyping);
  Stream<List<ChatEntity>> getChatsStream(String userId);
  Stream<List<MessageEntity>> getMessagesStream(String chatId);
  Stream<bool> getTypingStatusStream(String chatId, String userId);
}
