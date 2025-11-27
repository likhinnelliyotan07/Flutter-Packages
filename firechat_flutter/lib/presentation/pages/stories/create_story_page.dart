import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/config/fire_chat_settings.dart';
import '../../../core/di/injection_container.dart';
import '../../../core/widgets/custom_loader.dart';
import '../../../domain/entities/story_entity.dart';
import '../../bloc/story/story_bloc.dart';
import '../../bloc/story/story_event.dart';
import '../../bloc/story/story_state.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_state.dart';

class CreateStoryPage extends StatefulWidget {
  const CreateStoryPage({super.key});

  @override
  State<CreateStoryPage> createState() => _CreateStoryPageState();
}

class _CreateStoryPageState extends State<CreateStoryPage> {
  File? _selectedMedia;
  StoryType? _mediaType;
  final _captionController = TextEditingController();
  bool _isUploading = false;

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  Future<void> _pickMedia(ImageSource source, StoryType type) async {
    try {
      File? file;
      if (type == StoryType.image) {
        file = await InjectionContainer.instance.mediaPickerService.pickImage(
          source: source,
        );
      } else {
        file = await InjectionContainer.instance.mediaPickerService.pickVideo(
          source: source,
        );
      }
      if (file != null) {
        setState(() {
          _selectedMedia = file;
          _mediaType = type;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<void> _createStory(String userId) async {
    if (_selectedMedia == null || _mediaType == null) return;

    setState(() => _isUploading = true);

    try {
      String mediaUrl;
      if (_mediaType == StoryType.image) {
        mediaUrl = await InjectionContainer.instance.storageRepository
            .uploadImage(_selectedMedia!.path, 'stories');
      } else {
        mediaUrl = await InjectionContainer.instance.storageRepository
            .uploadVideo(_selectedMedia!.path, 'stories');
      }

      if (!mounted) return;
      context.read<StoryBloc>().add(
        CreateStory(
          userId: userId,
          mediaUrl: mediaUrl,
          type: _mediaType!,
          caption: _captionController.text.trim().isEmpty
              ? null
              : _captionController.text.trim(),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    } finally {
      if (mounted) {
        setState(() => _isUploading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return BlocListener<StoryBloc, StoryState>(
      listener: (context, state) {
        if (state is StoryCreated) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Story created successfully')),
          );
        }
        if (state is StoryError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, authState) {
          if (authState is! AuthAuthenticated) {
            return const Scaffold(body: CustomLoader());
          }

          return Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              iconTheme: const IconThemeData(color: Colors.white),
              actions: [
                if (_selectedMedia != null)
                  TextButton(
                    onPressed: _isUploading
                        ? null
                        : () => _createStory(authState.user.uid),
                    child: const Text(
                      'Share',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
              ],
            ),
            body: _selectedMedia == null
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: Icon(
                            settings.cameraIcon,
                            size: 60,
                            color: Colors.white,
                          ),
                          onPressed: () =>
                              _pickMedia(ImageSource.camera, StoryType.image),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Camera',
                          style: TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 32),
                        IconButton(
                          icon: Icon(
                            settings.galleryIcon,
                            size: 60,
                            color: Colors.white,
                          ),
                          onPressed: () =>
                              _pickMedia(ImageSource.gallery, StoryType.image),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Gallery',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  )
                : Stack(
                    children: [
                      _mediaType == StoryType.image
                          ? Image.file(_selectedMedia!, fit: BoxFit.cover)
                          : const SizedBox(), // Video preview can be added
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.8),
                              ],
                            ),
                          ),
                          child: TextField(
                            controller: _captionController,
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: 'Add a caption...',
                              hintStyle: TextStyle(color: Colors.white70),
                              border: InputBorder.none,
                            ),
                            maxLines: 3,
                          ),
                        ),
                      ),
                      if (_isUploading)
                        Container(
                          color: Colors.black54,
                          child: const Center(child: CustomLoader()),
                        ),
                    ],
                  ),
          );
        },
      ),
    );
  }
}
