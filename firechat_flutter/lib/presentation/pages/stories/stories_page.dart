import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/config/fire_chat_settings.dart';
import '../../../core/di/injection_container.dart';
import '../../../core/widgets/custom_loader.dart';
import '../../bloc/story/story_bloc.dart';
import '../../bloc/story/story_event.dart';
import '../../bloc/story/story_state.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_state.dart';
import 'create_story_page.dart';
import 'story_viewer_page.dart';

class StoriesPage extends StatelessWidget {
  const StoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        if (authState is! AuthAuthenticated) {
          return const Scaffold(body: CustomLoader());
        }

        return BlocProvider(
          create: (context) => StoryBloc(
            storyRepository: InjectionContainer.instance.storyRepository,
          )..add(LoadFriendsStories(userId: authState.user.uid)),
          child: Scaffold(
            backgroundColor: settings.backgroundColor,
            appBar: AppBar(
              backgroundColor: settings.primaryColor,
              foregroundColor: settings.onPrimaryColor,
              title: Text('Stories', style: settings.appBarTitleStyle),
            ),
            body: BlocBuilder<StoryBloc, StoryState>(
              builder: (context, state) {
                if (state is StoryLoading) {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.all(8),
                    itemCount: 5,
                    itemBuilder: (context, index) => const ShimmerStoryItem(),
                  );
                }
                if (state is StoriesLoaded) {
                  if (state.stories.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            settings.storyIcon,
                            size: 80,
                            color: settings.onSurfaceColor.withValues(
                              alpha: 0.5,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No stories available',
                            style: TextStyle(
                              color: settings.onSurfaceColor.withValues(
                                alpha: 0.7,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.all(8),
                    itemCount: state.stories.length + 1, // +1 for add story
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return _AddStoryButton(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const CreateStoryPage(),
                              ),
                            );
                          },
                        );
                      }
                      final story = state.stories[index - 1];
                      return _StoryItem(
                        story: story,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => StoryViewerPage(
                                stories: state.stories,
                                initialIndex: index - 1,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                }
                if (state is StoryError) {
                  return Center(child: Text(state.message));
                }
                return const SizedBox.shrink();
              },
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CreateStoryPage(),
                  ),
                );
              },
              backgroundColor: settings.primaryColor,
              child: Icon(settings.addStoryIcon),
            ),
          ),
        );
      },
    );
  }
}

class _AddStoryButton extends StatelessWidget {
  final VoidCallback onTap;

  const _AddStoryButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 70,
        margin: const EdgeInsets.all(8),
        child: Column(
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: settings.storyBorderColor, width: 3),
                color: settings.backgroundColor,
              ),
              child: Icon(settings.addStoryIcon, color: settings.primaryColor),
            ),
            const SizedBox(height: 4),
            Text(
              'Your Story',
              style: TextStyle(fontSize: 12, color: settings.onSurfaceColor),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _StoryItem extends StatelessWidget {
  final dynamic story;
  final VoidCallback onTap;

  const _StoryItem({required this.story, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 70,
        margin: const EdgeInsets.all(8),
        child: Column(
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: settings.storyGradientStart,
                  width: 3,
                ),
              ),
              child: ClipOval(
                child: story.userPhotoUrl != null
                    ? Image.network(story.userPhotoUrl!, fit: BoxFit.cover)
                    : Icon(settings.profileIcon),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              story.userName ?? 'User',
              style: TextStyle(fontSize: 12, color: settings.onSurfaceColor),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
