import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:image_picker/image_picker.dart';
import '../../../core/config/fire_chat_settings.dart';
import '../../../core/di/injection_container.dart';
import '../../../core/widgets/custom_loader.dart';
import '../../../domain/entities/message_entity.dart';
import '../../bloc/chat/chat_bloc.dart';
import '../../bloc/chat/chat_event.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_state.dart';
import '../media/media_viewer_page.dart';

class ChatPage extends StatefulWidget {
  final String chatId;
  final String? receiverName;
  final String? receiverPhotoUrl;

  const ChatPage({
    super.key,
    required this.chatId,
    this.receiverName,
    this.receiverPhotoUrl,
  });

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  MessageEntity? _replyToMessage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage(String userId, {String? mediaUrl, MessageType? type}) {
    final content = type == MessageType.text
        ? _messageController.text.trim()
        : _messageController.text.trim().isEmpty
        ? (type == MessageType.image
              ? '📷 Photo'
              : type == MessageType.video
              ? '🎥 Video'
              : '📄 Document')
        : _messageController.text.trim();

    if (content.isEmpty && mediaUrl == null) return;

    final message = MessageEntity(
      id: '',
      chatId: widget.chatId,
      senderId: userId,
      content: content,
      type: type ?? MessageType.text,
      status: MessageStatus.sending,
      timestamp: DateTime.now(),
      mediaUrl: mediaUrl,
      replyToMessageId: _replyToMessage?.id,
      replyToMessage: _replyToMessage,
    );

    context.read<ChatBloc>().add(SendMessage(message: message));
    _messageController.clear();
    setState(() => _replyToMessage = null);
  }

  Future<void> _pickAndSendImage(String userId) async {
    try {
      final file = await InjectionContainer.instance.mediaPickerService
          .pickImage(source: ImageSource.gallery);
      if (file != null && mounted) {
        // Upload image
        final url = await InjectionContainer.instance.storageRepository
            .uploadImage(file.path, 'chat_images');
        if (mounted) {
          _sendMessage(userId, mediaUrl: url, type: MessageType.image);
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<void> _pickAndSendVideo(String userId) async {
    try {
      final file = await InjectionContainer.instance.mediaPickerService
          .pickVideo(source: ImageSource.gallery);
      if (file != null && mounted) {
        // Upload video
        final url = await InjectionContainer.instance.storageRepository
            .uploadVideo(file.path, 'chat_videos');
        if (mounted) {
          _sendMessage(userId, mediaUrl: url, type: MessageType.video);
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<void> _pickAndSendDocument(String userId) async {
    try {
      final result = await InjectionContainer.instance.mediaPickerService
          .pickDocument();
      if (result != null && result.files.single.path != null && mounted) {
        final file = File(result.files.single.path!);
        // Upload document
        final url = await InjectionContainer.instance.storageRepository
            .uploadDocument(file.path, 'chat_documents');
        if (mounted) {
          final message = MessageEntity(
            id: '',
            chatId: widget.chatId,
            senderId: userId,
            content: result.files.single.name,
            type: MessageType.document,
            status: MessageStatus.sending,
            timestamp: DateTime.now(),
            mediaUrl: url,
            fileName: result.files.single.name,
            fileSize: result.files.single.size,
          );
          context.read<ChatBloc>().add(SendMessage(message: message));
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  void _showMediaOptions(String userId) {
    final settings = FireChatSettings.instance;
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            if (settings.showMediaUploadOption)
              ListTile(
                leading: Icon(settings.cameraIcon),
                title: const Text('Camera'),
                onTap: () {
                  Navigator.pop(context);
                  InjectionContainer.instance.mediaPickerService
                      .pickImage(source: ImageSource.camera)
                      .then((file) {
                        if (file != null) {
                          InjectionContainer.instance.storageRepository
                              .uploadImage(file.path, 'chat_images')
                              .then((url) {
                                _sendMessage(
                                  userId,
                                  mediaUrl: url,
                                  type: MessageType.image,
                                );
                              });
                        }
                      });
                },
              ),
            if (settings.showMediaUploadOption)
              ListTile(
                leading: Icon(settings.galleryIcon),
                title: const Text('Gallery'),
                onTap: () {
                  Navigator.pop(context);
                  _pickAndSendImage(userId);
                },
              ),
            if (settings.showVideoUploadOption)
              ListTile(
                leading: Icon(settings.videoIcon),
                title: const Text('Video'),
                onTap: () {
                  Navigator.pop(context);
                  _pickAndSendVideo(userId);
                },
              ),
            if (settings.showDocumentUploadOption)
              ListTile(
                leading: Icon(settings.documentIcon),
                title: const Text('Document'),
                onTap: () {
                  Navigator.pop(context);
                  _pickAndSendDocument(userId);
                },
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        if (authState is! AuthAuthenticated) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return BlocProvider(
          create: (context) =>
              ChatBloc(
                  chatRepository: InjectionContainer.instance.chatRepository,
                )
                ..add(LoadMessages(chatId: widget.chatId))
                ..add(
                  MarkAsRead(chatId: widget.chatId, userId: authState.user.uid),
                ),
          child: StreamBuilder<List<MessageEntity>>(
            stream: InjectionContainer.instance.chatRepository
                .getMessagesStream(widget.chatId),
            builder: (context, snapshot) {
              return Scaffold(
                backgroundColor: settings.backgroundColor,
                appBar: AppBar(
                  backgroundColor: settings.primaryColor,
                  foregroundColor: settings.onPrimaryColor,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                  title: Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: widget.receiverPhotoUrl != null
                            ? NetworkImage(widget.receiverPhotoUrl!)
                            : null,
                        child: widget.receiverPhotoUrl == null
                            ? Icon(settings.profileIcon)
                            : null,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.receiverName ?? 'Chat',
                              style: settings.appBarTitleStyle.copyWith(
                                fontSize: 16,
                              ),
                            ),
                            if (settings.showOnlineStatus)
                              Text(
                                'Online',
                                style: settings.chatTimestampStyle.copyWith(
                                  fontSize: 12,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    if (settings.showCallButton)
                      IconButton(
                        icon: Icon(settings.callIcon),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CallPage(
                                chatId: widget.chatId,
                                receiverId: '',
                                isVideoCall: false,
                              ),
                            ),
                          );
                        },
                      ),
                    if (settings.showVideoCallButton)
                      IconButton(
                        icon: Icon(settings.videoCallIcon),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CallPage(
                                chatId: widget.chatId,
                                receiverId: '',
                                isVideoCall: true,
                              ),
                            ),
                          );
                        },
                      ),
                    PopupMenuButton(
                      icon: Icon(settings.moreVertIcon),
                      itemBuilder: (context) => [
                        if (settings.showDeleteChatOption)
                          PopupMenuItem(
                            value: 'delete',
                            child: Row(
                              children: [
                                Icon(settings.deleteIcon),
                                const SizedBox(width: 8),
                                const Text('Delete Chat'),
                              ],
                            ),
                          ),
                      ],
                      onSelected: (value) {
                        if (value == 'delete') {
                          context.read<ChatBloc>().add(
                            DeleteChat(chatId: widget.chatId),
                          );
                          Navigator.pop(context);
                        }
                      },
                    ),
                  ],
                ),
                body: Column(
                  children: [
                    if (_replyToMessage != null)
                      Container(
                        padding: const EdgeInsets.all(8),
                        color: settings.surfaceColor,
                        child: Row(
                          children: [
                            Icon(settings.replyIcon, size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Replying to',
                                    style: settings.chatTimestampStyle,
                                  ),
                                  Text(
                                    _replyToMessage!.content,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: settings.chatMessageTextStyle,
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                setState(() => _replyToMessage = null);
                              },
                            ),
                          ],
                        ),
                      ),
                    Expanded(
                      child: snapshot.hasData
                          ? ListView.builder(
                              controller: _scrollController,
                              reverse: true,
                              padding: const EdgeInsets.all(16),
                              itemCount: snapshot.data!.length,
                              itemBuilder: (context, index) {
                                final message = snapshot.data![index];
                                final isMe =
                                    message.senderId == authState.user.uid;
                                return _MessageBubble(
                                  message: message,
                                  isMe: isMe,
                                  onReply: () {
                                    setState(() => _replyToMessage = message);
                                  },
                                  onDelete: () {
                                    context.read<ChatBloc>().add(
                                      DeleteMessage(
                                        messageId: message.id,
                                        chatId: widget.chatId,
                                      ),
                                    );
                                  },
                                );
                              },
                            )
                          : const CustomLoader(),
                    ),
                    _MessageInput(
                      controller: _messageController,
                      onSend: () => _sendMessage(authState.user.uid),
                      onMediaTap: () => _showMediaOptions(authState.user.uid),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final MessageEntity message;
  final bool isMe;
  final VoidCallback onReply;
  final VoidCallback onDelete;

  const _MessageBubble({
    required this.message,
    required this.isMe,
    required this.onReply,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return GestureDetector(
      onLongPress: () {
        showModalBottomSheet(
          context: context,
          builder: (context) => SafeArea(
            child: Wrap(
              children: [
                if (settings.showReplyOption)
                  ListTile(
                    leading: Icon(settings.replyIcon),
                    title: const Text('Reply'),
                    onTap: () {
                      Navigator.pop(context);
                      onReply();
                    },
                  ),
                if (settings.showDeleteMessageOption && isMe)
                  ListTile(
                    leading: Icon(settings.deleteIcon),
                    title: const Text('Delete'),
                    onTap: () {
                      Navigator.pop(context);
                      onDelete();
                    },
                  ),
              ],
            ),
          ),
        );
      },
      child: Align(
        alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          margin: EdgeInsets.only(bottom: settings.chatBubbleMargin),
          padding: EdgeInsets.all(settings.chatBubblePadding),
          constraints: BoxConstraints(maxWidth: settings.chatBubbleMaxWidth),
          decoration: BoxDecoration(
            color: isMe
                ? settings.sentMessageBackgroundColor
                : settings.receivedMessageBackgroundColor,
            borderRadius: isMe
                ? settings.sentMessageBorderRadius
                : settings.receivedMessageBorderRadius,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (message.replyToMessage != null)
                Container(
                  padding: const EdgeInsets.all(8),
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.black12,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        message.replyToMessage!.content,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              if (message.type == MessageType.image && message.mediaUrl != null)
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MediaViewerPage(
                          mediaUrl: message.mediaUrl!,
                          type: 'image',
                        ),
                      ),
                    );
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      message.mediaUrl!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              if (message.type == MessageType.video && message.mediaUrl != null)
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MediaViewerPage(
                          mediaUrl: message.mediaUrl!,
                          type: 'video',
                        ),
                      ),
                    );
                  },
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        height: 200,
                        decoration: BoxDecoration(
                          color: Colors.black12,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: message.thumbnailUrl != null
                            ? Image.network(
                                message.thumbnailUrl!,
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      Icon(settings.playIcon, size: 48, color: Colors.white),
                    ],
                  ),
                ),
              if (message.type == MessageType.document)
                Row(
                  children: [
                    Icon(settings.documentIcon),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(message.fileName ?? 'Document'),
                          if (message.fileSize != null)
                            Text(
                              '${(message.fileSize! / 1024).toStringAsFixed(1)} KB',
                              style: settings.chatTimestampStyle,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              if (message.content.isNotEmpty)
                Text(
                  message.content,
                  style: settings.chatMessageTextStyle.copyWith(
                    color: isMe
                        ? settings.sentMessageTextColor
                        : settings.receivedMessageTextColor,
                  ),
                ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    timeago.format(message.timestamp),
                    style: settings.chatTimestampStyle.copyWith(fontSize: 10),
                  ),
                  if (isMe) ...[
                    const SizedBox(width: 4),
                    Icon(
                      message.status == MessageStatus.read
                          ? settings.checkAllIcon
                          : settings.checkIcon,
                      size: 14,
                      color: message.status == MessageStatus.read
                          ? Colors.blue
                          : Colors.grey,
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MessageInput extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final VoidCallback onMediaTap;

  const _MessageInput({
    required this.controller,
    required this.onSend,
    required this.onMediaTap,
  });

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: settings.surfaceColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (settings.showMediaUploadOption)
            IconButton(icon: Icon(settings.attachIcon), onPressed: onMediaTap),
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: 'Type a message...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
              ),
              maxLines: null,
              textCapitalization: TextCapitalization.sentences,
            ),
          ),
          IconButton(
            icon: Icon(settings.sendIcon, color: settings.primaryColor),
            onPressed: onSend,
          ),
        ],
      ),
    );
  }
}

// Placeholder for CallPage - to be implemented
class CallPage extends StatelessWidget {
  final String chatId;
  final String receiverId;
  final bool isVideoCall;

  const CallPage({
    super.key,
    required this.chatId,
    required this.receiverId,
    required this.isVideoCall,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(isVideoCall ? Icons.videocam : Icons.call, size: 80),
            const SizedBox(height: 16),
            Text(isVideoCall ? 'Video Call' : 'Voice Call'),
            const SizedBox(height: 24),
            const Text('Call functionality coming soon'),
          ],
        ),
      ),
    );
  }
}
