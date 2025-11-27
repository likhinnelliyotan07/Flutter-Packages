import 'package:equatable/equatable.dart';
import '../../../domain/entities/story_entity.dart';

abstract class StoryState extends Equatable {
  const StoryState();

  @override
  List<Object?> get props => [];
}

class StoryInitial extends StoryState {}

class StoryLoading extends StoryState {}

class StoriesLoaded extends StoryState {
  final List<StoryEntity> stories;

  const StoriesLoaded({required this.stories});

  @override
  List<Object?> get props => [stories];
}

class StoryCreated extends StoryState {
  final StoryEntity story;

  const StoryCreated({required this.story});

  @override
  List<Object?> get props => [story];
}

class StoryError extends StoryState {
  final String message;

  const StoryError({required this.message});

  @override
  List<Object?> get props => [message];
}
