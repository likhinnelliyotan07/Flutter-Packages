import '../../domain/entities/story_entity.dart';
import '../../domain/repositories/story_repository.dart';
import '../datasources/firebase_firestore_datasource.dart';

class StoryRepositoryImpl implements StoryRepository {
  final FirebaseFirestoreDataSource firestoreDataSource;

  StoryRepositoryImpl({required this.firestoreDataSource});

  @override
  Future<List<StoryEntity>> getStories(String userId) {
    return firestoreDataSource.getStories(userId);
  }

  @override
  Future<List<StoryEntity>> getFriendsStories(String userId) {
    return firestoreDataSource.getFriendsStories(userId);
  }

  @override
  Future<StoryEntity> createStory(
    String userId,
    String mediaUrl,
    StoryType type, {
    String? caption,
  }) {
    return firestoreDataSource.createStory(
      userId,
      mediaUrl,
      type,
      caption: caption,
    );
  }

  @override
  Future<void> deleteStory(String storyId) {
    return firestoreDataSource.deleteStory(storyId);
  }

  @override
  Future<void> viewStory(String storyId, String userId) {
    return firestoreDataSource.viewStory(storyId, userId);
  }

  @override
  Stream<List<StoryEntity>> getStoriesStream(String userId) {
    return firestoreDataSource.getStoriesStream(userId);
  }
}
