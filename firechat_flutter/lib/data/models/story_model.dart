import '../../domain/entities/story_entity.dart';

class StoryModel extends StoryEntity {
  const StoryModel({
    required super.id,
    required super.userId,
    super.userName,
    super.userPhotoUrl,
    required super.type,
    required super.mediaUrl,
    super.thumbnailUrl,
    super.caption,
    required super.createdAt,
    required super.expiresAt,
    super.viewers,
    super.views,
  });

  factory StoryModel.fromJson(Map<String, dynamic> json) {
    return StoryModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      userName: json['userName'] as String?,
      userPhotoUrl: json['userPhotoUrl'] as String?,
      type: StoryType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => StoryType.image,
      ),
      mediaUrl: json['mediaUrl'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      caption: json['caption'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      viewers: List<String>.from(json['viewers'] as List? ?? []),
      views:
          (json['views'] as List?)
              ?.map((v) => StoryViewModel.fromJson(v as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'userPhotoUrl': userPhotoUrl,
      'type': type.name,
      'mediaUrl': mediaUrl,
      'thumbnailUrl': thumbnailUrl,
      'caption': caption,
      'createdAt': createdAt.toIso8601String(),
      'expiresAt': expiresAt.toIso8601String(),
      'viewers': viewers,
      'views': views.map((v) => (v as StoryViewModel).toJson()).toList(),
    };
  }
}

class StoryViewModel extends StoryViewEntity {
  const StoryViewModel({
    required super.userId,
    super.userName,
    super.userPhotoUrl,
    required super.viewedAt,
  });

  factory StoryViewModel.fromJson(Map<String, dynamic> json) {
    return StoryViewModel(
      userId: json['userId'] as String,
      userName: json['userName'] as String?,
      userPhotoUrl: json['userPhotoUrl'] as String?,
      viewedAt: DateTime.parse(json['viewedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'userName': userName,
      'userPhotoUrl': userPhotoUrl,
      'viewedAt': viewedAt.toIso8601String(),
    };
  }
}
