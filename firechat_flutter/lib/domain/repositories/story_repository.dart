import '../entities/story_entity.dart';

abstract class StoryRepository {
  Future<List<StoryEntity>> getStories(String userId);
  Future<List<StoryEntity>> getFriendsStories(String userId);
  Future<StoryEntity> createStory(
    String userId,
    String mediaUrl,
    StoryType type, {
    String? caption,
  });
  Future<void> deleteStory(String storyId);
  Future<void> viewStory(String storyId, String userId);
  Stream<List<StoryEntity>> getStoriesStream(String userId);
}
