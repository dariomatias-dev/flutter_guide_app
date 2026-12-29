import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MusicPlayerScreenSample(),
    ),
  );
}

const _songs = <({String title, String artist, int seconds, Color color})>[
  (
    title: 'Paper Boats',
    artist: 'Lena Moreau',
    seconds: 214,
    color: Color(0xFF7B4FA3),
  ),
  (
    title: 'North Window',
    artist: 'The Slow Hours',
    seconds: 187,
    color: Color(0xFF1F6F78),
  ),
  (
    title: 'Late Train',
    artist: 'Ivo Santos',
    seconds: 241,
    color: Color(0xFFA64B2A),
  ),
];

String _time(double seconds) {
  final total = seconds.round();

  return '${total ~/ 60}:${(total % 60).toString().padLeft(2, '0')}';
}

/// Sample demonstrating `MusicPlayerScreenSample`.
class MusicPlayerScreenSample extends StatefulWidget {
  /// Creates a [MusicPlayerScreenSample].
  const MusicPlayerScreenSample({super.key});

  @override
  State<MusicPlayerScreenSample> createState() =>
      _MusicPlayerScreenSampleState();
}

class _MusicPlayerScreenSampleState extends State<MusicPlayerScreenSample>
    with SingleTickerProviderStateMixin {
  int _index = 0;

  /// Stands in for a real player: its value is the share already played.
  late final _progress =
      AnimationController(
        vsync: this,
        duration: Duration(seconds: _songs[_index].seconds),
        value: 0.3,
      )..addStatusListener((status) {
        if (status == AnimationStatus.completed) _skip(1);
      });

  @override
  void dispose() {
    _progress.dispose();

    super.dispose();
  }

  void _togglePlay() {
    setState(() {
      _progress.isAnimating ? _progress.stop() : _progress.forward();
    });
  }

  void _skip(int step) {
    setState(() {
      _index = (_index + step) % _songs.length;
      _progress
        ..duration = Duration(seconds: _songs[_index].seconds)
        ..forward(from: 0);
    });
  }

  void _seek(double value) {
    final wasPlaying = _progress.isAnimating;
    _progress.value = value;

    if (wasPlaying && value < 1) _progress.forward();
  }

  @override
  Widget build(BuildContext context) {
    final song = _songs[_index];

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[song.color, const Color(0xFF121212)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: <Widget>[
                Expanded(
                  child: Center(
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: song.color,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: const <BoxShadow>[
                            BoxShadow(
                              color: Colors.black38,
                              blurRadius: 24,
                              offset: Offset(0, 12),
                            ),
                          ],
                        ),
                        child: const FittedBox(
                          child: Padding(
                            padding: EdgeInsets.all(12),
                            child: Icon(Icons.album, color: Colors.white70),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  song.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  song.artist,
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 16),
                AnimatedBuilder(
                  animation: _progress,
                  builder: (context, _) {
                    return Column(
                      children: <Widget>[
                        Slider(
                          value: _progress.value,
                          onChanged: _seek,
                          activeColor: Colors.white,
                          inactiveColor: Colors.white24,
                          semanticFormatterCallback: (value) =>
                              _time(value * song.seconds),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Text(
                                _time(_progress.value * song.seconds),
                                style: const TextStyle(color: Colors.white70),
                              ),
                              Text(
                                _time(song.seconds.toDouble()),
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    IconButton(
                      tooltip: 'Previous',
                      onPressed: () => _skip(-1),
                      iconSize: 40,
                      color: Colors.white,
                      icon: const Icon(Icons.skip_previous),
                    ),
                    const SizedBox(width: 16),
                    IconButton.filled(
                      tooltip: _progress.isAnimating ? 'Pause' : 'Play',
                      onPressed: _togglePlay,
                      iconSize: 48,
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: song.color,
                      ),
                      icon: Icon(
                        _progress.isAnimating ? Icons.pause : Icons.play_arrow,
                      ),
                    ),
                    const SizedBox(width: 16),
                    IconButton(
                      tooltip: 'Next',
                      onPressed: () => _skip(1),
                      iconSize: 40,
                      color: Colors.white,
                      icon: const Icon(Icons.skip_next),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
