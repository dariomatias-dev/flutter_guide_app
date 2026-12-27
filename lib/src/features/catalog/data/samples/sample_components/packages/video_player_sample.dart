import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: VideoPlayerSample(),
    ),
  );
}

/// Sample demonstrating `VideoPlayerSample`.
class VideoPlayerSample extends StatefulWidget {
  /// Creates a [VideoPlayerSample].
  const VideoPlayerSample({super.key});

  @override
  State<VideoPlayerSample> createState() => _VideoPlayerSampleState();
}

class _VideoPlayerSampleState extends State<VideoPlayerSample> {
  bool _isLoading = true;
  late VideoPlayerController _controller;
  bool _isNetworkUrl = true;

  Future<void> _initializeVideoPlayer() async {
    setState(() {
      _isLoading = true;
    });

    _controller = _isNetworkUrl
        ? VideoPlayerController.networkUrl(
            Uri.parse(
              'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
            ),
          )
        : VideoPlayerController.asset(
            'assets/videos/bee.mp4',
          );

    await _controller.initialize();

    _controller.addListener(_setListeners);

    setState(() {
      _isLoading = false;
    });
  }

  void _setListeners() {
    if (_controller.value.isCompleted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    unawaited(_initializeVideoPlayer());

    super.initState();
  }

  @override
  void dispose() {
    _controller.removeListener(_setListeners);
    unawaited(_controller.dispose());

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _isLoading
            ? const CircularProgressIndicator()
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    'Video Origin: ${_isNetworkUrl ? 'Network' : 'Asset'}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 12),
                  AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: VideoPlayer(_controller),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      FloatingActionButton.small(
                        heroTag: 'restoreButton',
                        onPressed: () {
                          setState(() {
                            unawaited(_controller.seekTo(Duration.zero));
                            unawaited(_controller.pause());
                          });
                        },
                        child: const Icon(
                          Icons.restore,
                        ),
                      ),
                      const SizedBox(width: 12),
                      FloatingActionButton(
                        heroTag: 'playPauseButton',
                        onPressed: () {
                          setState(() {
                            unawaited(
                              _controller.value.isPlaying
                                  ? _controller.pause()
                                  : _controller.play(),
                            );
                          });
                        },
                        child: Icon(
                          _controller.value.isPlaying
                              ? Icons.pause
                              : Icons.play_arrow,
                        ),
                      ),
                      const SizedBox(width: 12),
                      FloatingActionButton.small(
                        heroTag: 'loopButton',
                        onPressed: () {
                          setState(() {
                            unawaited(
                              _controller.setLooping(
                                !_controller.value.isLooping,
                              ),
                            );
                          });
                        },
                        child: Icon(
                          _controller.value.isLooping ? Icons.stop : Icons.loop,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      _isNetworkUrl = !_isNetworkUrl;

                      unawaited(_initializeVideoPlayer());
                    },
                    child: Text(
                      _isNetworkUrl ? 'Asset Video' : 'Network Video',
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
