import '../../entities/story_entity.dart';
import '../../repositories/story_repository.dart';

class CreateStory {
  final StoryRepository repository;

  CreateStory(this.repository);

  Future<StoryEntity> call(
    String userId,
    String mediaUrl,
    StoryType type, {
    String? caption,
  }) {
    return repository.createStory(userId, mediaUrl, type, caption: caption);
  }
}
