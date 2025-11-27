import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:video_player/video_player.dart';
import '../../../core/config/fire_chat_settings.dart';
import '../../../core/widgets/custom_loader.dart';
import '../../../domain/entities/story_entity.dart';

class StoryViewerPage extends StatefulWidget {
  final List<dynamic> stories;
  final int initialIndex;

  const StoryViewerPage({
    super.key,
    required this.stories,
    this.initialIndex = 0,
  });

  @override
  State<StoryViewerPage> createState() => _StoryViewerPageState();
}

class _StoryViewerPageState extends State<StoryViewerPage> {
  late PageController _pageController;
  late int _currentIndex;
  VideoPlayerController? _videoController;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    if (widget.stories.isEmpty) {
      return Scaffold(
        body: Center(
          child: Text(
            'No stories',
            style: TextStyle(color: settings.onSurfaceColor),
          ),
        ),
      );
    }

    final story = widget.stories[_currentIndex];
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: widget.stories.length,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              final storyItem = widget.stories[index];
              return storyItem.type == StoryType.image
                  ? CachedNetworkImage(
                      imageUrl: storyItem.mediaUrl,
                      fit: BoxFit.contain,
                      placeholder: (context, url) => const CustomLoader(),
                    )
                  : const SizedBox(); // Video player can be added
            },
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: story.userPhotoUrl != null
                            ? NetworkImage(story.userPhotoUrl!)
                            : null,
                        child: story.userPhotoUrl == null
                            ? Icon(settings.profileIcon)
                            : null,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              story.userName ?? 'User',
                              style: settings.storyUsernameStyle,
                            ),
                            if (story.caption != null)
                              Text(
                                story.caption!,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
