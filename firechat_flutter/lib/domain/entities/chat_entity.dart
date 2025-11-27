import 'package:equatable/equatable.dart';
import 'message_entity.dart';

class ChatEntity extends Equatable {
  final String id;
  final String? name;
  final String? photoUrl;
  final List<String> participants;
  final bool isGroup;
  final String? lastMessageId;
  final MessageEntity? lastMessage;
  final DateTime? lastMessageTime;
  final int unreadCount;
  final Map<String, DateTime> readReceipts;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ChatEntity({
    required this.id,
    this.name,
    this.photoUrl,
    required this.participants,
    this.isGroup = false,
    this.lastMessageId,
    this.lastMessage,
    this.lastMessageTime,
    this.unreadCount = 0,
    this.readReceipts = const {},
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    photoUrl,
    participants,
    isGroup,
    lastMessageId,
    lastMessage,
    lastMessageTime,
    unreadCount,
    readReceipts,
    createdAt,
    updatedAt,
  ];
}
