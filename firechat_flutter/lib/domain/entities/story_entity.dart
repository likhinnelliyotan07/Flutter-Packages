import 'package:equatable/equatable.dart';

enum StoryType { image, video }

class StoryEntity extends Equatable {
  final String id;
  final String userId;
  final String? userName;
  final String? userPhotoUrl;
  final StoryType type;
  final String mediaUrl;
  final String? thumbnailUrl;
  final String? caption;
  final DateTime createdAt;
  final DateTime expiresAt;
  final List<String> viewers;
  final List<StoryViewEntity> views;

  const StoryEntity({
    required this.id,
    required this.userId,
    this.userName,
    this.userPhotoUrl,
    required this.type,
    required this.mediaUrl,
    this.thumbnailUrl,
    this.caption,
    required this.createdAt,
    required this.expiresAt,
    this.viewers = const [],
    this.views = const [],
  });

  bool get isExpired => DateTime.now().isAfter(expiresAt);

  @override
  List<Object?> get props => [
    id,
    userId,
    userName,
    userPhotoUrl,
    type,
    mediaUrl,
    thumbnailUrl,
    caption,
    createdAt,
    expiresAt,
    viewers,
    views,
  ];
}

class StoryViewEntity extends Equatable {
  final String userId;
  final String? userName;
  final String? userPhotoUrl;
  final DateTime viewedAt;

  const StoryViewEntity({
    required this.userId,
    this.userName,
    this.userPhotoUrl,
    required this.viewedAt,
  });

  @override
  List<Object?> get props => [userId, userName, userPhotoUrl, viewedAt];
}
