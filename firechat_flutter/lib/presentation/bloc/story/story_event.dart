import 'package:equatable/equatable.dart';
import '../../../domain/entities/story_entity.dart';

abstract class StoryEvent extends Equatable {
  const StoryEvent();

  @override
  List<Object?> get props => [];
}

class LoadStories extends StoryEvent {
  final String userId;

  const LoadStories({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class LoadFriendsStories extends StoryEvent {
  final String userId;

  const LoadFriendsStories({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class CreateStory extends StoryEvent {
  final String userId;
  final String mediaUrl;
  final StoryType type;
  final String? caption;

  const CreateStory({
    required this.userId,
    required this.mediaUrl,
    required this.type,
    this.caption,
  });

  @override
  List<Object?> get props => [userId, mediaUrl, type, caption];
}

class DeleteStory extends StoryEvent {
  final String storyId;

  const DeleteStory({required this.storyId});

  @override
  List<Object?> get props => [storyId];
}

class ViewStory extends StoryEvent {
  final String storyId;
  final String userId;

  const ViewStory({required this.storyId, required this.userId});

  @override
  List<Object?> get props => [storyId, userId];
}
