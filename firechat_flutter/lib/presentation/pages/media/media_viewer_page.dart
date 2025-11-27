import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/widgets/custom_loader.dart';

class MediaViewerPage extends StatefulWidget {
  final String mediaUrl;
  final String type; // 'image' or 'video'

  const MediaViewerPage({
    super.key,
    required this.mediaUrl,
    required this.type,
  });

  @override
  State<MediaViewerPage> createState() => _MediaViewerPageState();
}

class _MediaViewerPageState extends State<MediaViewerPage> {
  VideoPlayerController? _videoController;
  bool _isVideoInitialized = false;

  @override
  void initState() {
    super.initState();
    if (widget.type == 'video') {
      _initializeVideo();
    }
  }

  Future<void> _initializeVideo() async {
    _videoController = VideoPlayerController.networkUrl(
      Uri.parse(widget.mediaUrl),
    );
    await _videoController!.initialize();
    setState(() {
      _isVideoInitialized = true;
    });
    _videoController!.play();
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: widget.type == 'image'
            ? InteractiveViewer(
                child: CachedNetworkImage(
                  imageUrl: widget.mediaUrl,
                  placeholder: (context, url) => const CustomLoader(),
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.error, color: Colors.white),
                  fit: BoxFit.contain,
                ),
              )
            : _isVideoInitialized && _videoController != null
            ? AspectRatio(
                aspectRatio: _videoController!.value.aspectRatio,
                child: VideoPlayer(_videoController!),
              )
            : const CustomLoader(),
      ),
    );
  }
}
