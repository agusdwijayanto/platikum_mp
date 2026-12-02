import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:audioplayers/audioplayers.dart';

class P13AudioVideoPage extends StatefulWidget {
  const P13AudioVideoPage({super.key});

  @override
  State<P13AudioVideoPage> createState() => _P13AudioVideoPageState();
}

class _P13AudioVideoPageState extends State<P13AudioVideoPage> {
  // Controller video
  late VideoPlayerController _videoController;
  bool _isVideoInitialized = false;
  bool _isVideoPlaying = false;
  Duration _videoPosition = Duration.zero;
  Duration _videoDuration = Duration.zero;

  // Controller audio
  late AudioPlayer _audioPlayer;
  bool _isAudioPlaying = false;
  Duration _audioPosition = Duration.zero;
  Duration _audioDuration = Duration.zero;

  @override
  void initState() {
    super.initState();
    _initVideo();
    _initAudio();
  }

  void _initVideo() {
    _videoController = VideoPlayerController.networkUrl(
      Uri.parse(
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4'),
    )..initialize().then((_) {
        if (!mounted) return;
        setState(() {
          _isVideoInitialized = true;
          _videoDuration = _videoController.value.duration;
        });
      });

    _videoController.addListener(() {
      if (!mounted) return;
      setState(() {
        _videoPosition = _videoController.value.position;
        _isVideoPlaying = _videoController.value.isPlaying;
      });
    });
  }

  void _initAudio() {
    _audioPlayer = AudioPlayer();

    _audioPlayer.onPositionChanged.listen((pos) {
      if (!mounted) return;
      setState(() {
        _audioPosition = pos;
      });
    });

    _audioPlayer.onDurationChanged.listen((dur) {
      if (!mounted) return;
      setState(() {
        _audioDuration = dur;
      });
    });

    _audioPlayer.onPlayerStateChanged.listen((state) {
      if (!mounted) return;
      setState(() {
        _isAudioPlaying = state == PlayerState.playing;
      });
    });
  }

  @override
  void dispose() {
    _videoController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

String _formatDuration(Duration duration) {
  String twoDigits(int n) => n.toString().padLeft(2, '0');
  final minutes = twoDigits(duration.inMinutes.remainder(60));
  final seconds = twoDigits(duration.inSeconds.remainder(60));
  if (duration.inHours > 0) {
    return '${duration.inHours}:$minutes:$seconds';
  }
  return '$minutes:$seconds';
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pertemuan 13 - Audio & Video Player'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Bagian 1: Video Player',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    _isVideoInitialized
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: AspectRatio(
                              aspectRatio: _videoController.value.aspectRatio,
                              child: VideoPlayer(_videoController),
                            ),
                          )
                        : const SizedBox(
                            height: 200,
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                    const SizedBox(height: 12),
                    Slider(
                      min: 0,
                      max: _videoDuration.inMilliseconds.toDouble() > 0
                          ? _videoDuration.inMilliseconds.toDouble()
                          : 1.0,
                      value: _videoPosition.inMilliseconds.toDouble().clamp(
                          0.0,
                          _videoDuration.inMilliseconds.toDouble() > 0
                              ? _videoDuration.inMilliseconds.toDouble()
                              : 1.0),
                      onChanged: (value) {
                        _videoController.seekTo(
                            Duration(milliseconds: value.toInt()));
                      },
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(_formatDuration(_videoPosition)),
                          Text(_formatDuration(_videoDuration)),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          iconSize: 48,
                          icon: Icon(_isVideoPlaying
                              ? Icons.pause_circle_filled
                              : Icons.play_circle_filled),
                          onPressed: () {
                            setState(() {
                              if (_isVideoPlaying) {
                                _videoController.pause();
                              } else {
                                _videoController.play();
                              }
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Bagian 2: Audio Player',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const ListTile(
                      leading: Icon(Icons.music_note,
                          size: 40, color: Colors.blue),
                      title: Text('SoundHelix Song 1'),
                      subtitle: Text('Streaming dari internet'),
                    ),
                    const SizedBox(height: 12),
                    Slider(
                      min: 0,
                      max: _audioDuration.inMilliseconds.toDouble() > 0
                          ? _audioDuration.inMilliseconds.toDouble()
                          : 1.0,
                      value: _audioPosition.inMilliseconds.toDouble().clamp(
                          0.0,
                          _audioDuration.inMilliseconds.toDouble() > 0
                              ? _audioDuration.inMilliseconds.toDouble()
                              : 1.0),
                      onChanged: (value) {
                        _audioPlayer.seek(
                            Duration(milliseconds: value.toInt()));
                      },
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(_formatDuration(_audioPosition)),
                          Text(_formatDuration(_audioDuration)),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          iconSize: 48,
                          icon: Icon(_isAudioPlaying
                              ? Icons.pause_circle_filled
                              : Icons.play_circle_filled),
                          onPressed: () async {
                            if (_isAudioPlaying) {
                              await _audioPlayer.pause();
                            } else {
                              await _audioPlayer.play(UrlSource(
                                  'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3'));
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
