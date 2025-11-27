import 'package:equatable/equatable.dart';
import '../../../domain/entities/message_entity.dart';

abstract class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object?> get props => [];
}

class LoadChats extends ChatEvent {
  final String userId;

  const LoadChats({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class LoadMessages extends ChatEvent {
  final String chatId;

  const LoadMessages({required this.chatId});

  @override
  List<Object?> get props => [chatId];
}

class SendMessage extends ChatEvent {
  final MessageEntity message;

  const SendMessage({required this.message});

  @override
  List<Object?> get props => [message];
}

class DeleteMessage extends ChatEvent {
  final String messageId;
  final String chatId;

  const DeleteMessage({required this.messageId, required this.chatId});

  @override
  List<Object?> get props => [messageId, chatId];
}

class DeleteChat extends ChatEvent {
  final String chatId;

  const DeleteChat({required this.chatId});

  @override
  List<Object?> get props => [chatId];
}

class MarkAsRead extends ChatEvent {
  final String chatId;
  final String userId;

  const MarkAsRead({required this.chatId, required this.userId});

  @override
  List<Object?> get props => [chatId, userId];
}

class UpdateTypingStatus extends ChatEvent {
  final String chatId;
  final String userId;
  final bool isTyping;

  const UpdateTypingStatus({
    required this.chatId,
    required this.userId,
    required this.isTyping,
  });

  @override
  List<Object?> get props => [chatId, userId, isTyping];
}
