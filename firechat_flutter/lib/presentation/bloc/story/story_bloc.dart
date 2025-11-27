import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/story_repository.dart';
import 'story_event.dart';
import 'story_state.dart';

class StoryBloc extends Bloc<StoryEvent, StoryState> {
  final StoryRepository storyRepository;

  StoryBloc({required this.storyRepository}) : super(StoryInitial()) {
    on<LoadStories>(_onLoadStories);
    on<LoadFriendsStories>(_onLoadFriendsStories);
    on<CreateStory>(_onCreateStory);
    on<DeleteStory>(_onDeleteStory);
    on<ViewStory>(_onViewStory);
  }

  Future<void> _onLoadStories(
    LoadStories event,
    Emitter<StoryState> emit,
  ) async {
    emit(StoryLoading());
    try {
      final stories = await storyRepository.getStories(event.userId);
      emit(StoriesLoaded(stories: stories));
    } catch (e) {
      emit(StoryError(message: e.toString()));
    }
  }

  Future<void> _onLoadFriendsStories(
    LoadFriendsStories event,
    Emitter<StoryState> emit,
  ) async {
    emit(StoryLoading());
    try {
      final stories = await storyRepository.getFriendsStories(event.userId);
      emit(StoriesLoaded(stories: stories));
    } catch (e) {
      emit(StoryError(message: e.toString()));
    }
  }

  Future<void> _onCreateStory(
    CreateStory event,
    Emitter<StoryState> emit,
  ) async {
    emit(StoryLoading());
    try {
      final story = await storyRepository.createStory(
        event.userId,
        event.mediaUrl,
        event.type,
        caption: event.caption,
      );
      emit(StoryCreated(story: story));
    } catch (e) {
      emit(StoryError(message: e.toString()));
    }
  }

  Future<void> _onDeleteStory(
    DeleteStory event,
    Emitter<StoryState> emit,
  ) async {
    try {
      await storyRepository.deleteStory(event.storyId);
      // Reload stories after deletion
    } catch (e) {
      emit(StoryError(message: e.toString()));
    }
  }

  Future<void> _onViewStory(ViewStory event, Emitter<StoryState> emit) async {
    try {
      await storyRepository.viewStory(event.storyId, event.userId);
    } catch (e) {
      emit(StoryError(message: e.toString()));
    }
  }
}
