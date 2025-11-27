import '../../domain/entities/chat_entity.dart';
import 'message_model.dart';

class ChatModel extends ChatEntity {
  const ChatModel({
    required super.id,
    super.name,
    super.photoUrl,
    required super.participants,
    super.isGroup,
    super.lastMessageId,
    super.lastMessage,
    super.lastMessageTime,
    super.unreadCount,
    super.readReceipts,
    required super.createdAt,
    required super.updatedAt,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return ChatModel(
      id: json['id'] as String,
      name: json['name'] as String?,
      photoUrl: json['photoUrl'] as String?,
      participants: List<String>.from(json['participants'] as List),
      isGroup: json['isGroup'] as bool? ?? false,
      lastMessageId: json['lastMessageId'] as String?,
      lastMessage: json['lastMessage'] != null
          ? MessageModel.fromJson(json['lastMessage'] as Map<String, dynamic>)
          : null,
      lastMessageTime: json['lastMessageTime'] != null
          ? DateTime.parse(json['lastMessageTime'] as String)
          : null,
      unreadCount: json['unreadCount'] as int? ?? 0,
      readReceipts: json['readReceipts'] != null
          ? Map<String, DateTime>.from(
              (json['readReceipts'] as Map).map(
                (k, v) => MapEntry(k as String, DateTime.parse(v as String)),
              ),
            )
          : {},
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'photoUrl': photoUrl,
      'participants': participants,
      'isGroup': isGroup,
      'lastMessageId': lastMessageId,
      'lastMessage': lastMessage != null
          ? (lastMessage as MessageModel).toJson()
          : null,
      'lastMessageTime': lastMessageTime?.toIso8601String(),
      'unreadCount': unreadCount,
      'readReceipts': readReceipts.map(
        (k, v) => MapEntry(k, v.toIso8601String()),
      ),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
