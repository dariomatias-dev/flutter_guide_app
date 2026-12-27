import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LottieSample(),
    ),
  );
}

/// Sample demonstrating `LottieSample`.
class LottieSample extends StatefulWidget {
  /// Creates a [LottieSample].
  const LottieSample({super.key});

  @override
  State<LottieSample> createState() => _LottieSampleState();
}

class _LottieSampleState extends State<LottieSample>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
  );

  void _toggle() {
    setState(() {
      if (_controller.isAnimating) {
        _controller.stop();
      } else {
        _controller.repeat();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Lottie.asset(
              'assets/animations/loading.json',
              width: 240,
              height: 240,
              controller: _controller,
              onLoaded: (composition) {
                // The file defines how long the animation lasts.
                setState(() {
                  _controller
                    ..duration = composition.duration
                    ..repeat();
                });
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _controller.duration == null ? null : _toggle,
              child: Text(_controller.isAnimating ? 'Pause' : 'Play'),
            ),
          ],
        ),
      ),
    );
  }
}
