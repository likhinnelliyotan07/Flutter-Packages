import 'package:equatable/equatable.dart';

enum MessageType { text, image, video, document, audio, location }

enum MessageStatus { sending, sent, delivered, read, failed }

class MessageEntity extends Equatable {
  final String id;
  final String chatId;
  final String senderId;
  final String? receiverId;
  final String? groupId;
  final String content;
  final MessageType type;
  final MessageStatus status;
  final String? mediaUrl;
  final String? thumbnailUrl;
  final String? fileName;
  final int? fileSize;
  final String? replyToMessageId;
  final MessageEntity? replyToMessage;
  final DateTime timestamp;
  final DateTime? editedAt;
  final bool isDeleted;

  const MessageEntity({
    required this.id,
    required this.chatId,
    required this.senderId,
    this.receiverId,
    this.groupId,
    required this.content,
    required this.type,
    required this.status,
    this.mediaUrl,
    this.thumbnailUrl,
    this.fileName,
    this.fileSize,
    this.replyToMessageId,
    this.replyToMessage,
    required this.timestamp,
    this.editedAt,
    this.isDeleted = false,
  });

  @override
  List<Object?> get props => [
    id,
    chatId,
    senderId,
    receiverId,
    groupId,
    content,
    type,
    status,
    mediaUrl,
    thumbnailUrl,
    fileName,
    fileSize,
    replyToMessageId,
    replyToMessage,
    timestamp,
    editedAt,
    isDeleted,
  ];
}
