import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AnimatedPositionedSample(),
    ),
  );
}

/// Sample demonstrating `AnimatedPositionedSample`.
class AnimatedPositionedSample extends StatefulWidget {
  /// Creates a [AnimatedPositionedSample].
  const AnimatedPositionedSample({super.key});

  @override
  State<AnimatedPositionedSample> createState() =>
      _AnimatedPositionedSampleState();
}

class _AnimatedPositionedSampleState extends State<AnimatedPositionedSample> {
  bool _moved = false;

  void _toggle() {
    setState(() {
      _moved = !_moved;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: 260,
              height: 260,
              color: Colors.blue.shade100,
              child: Stack(
                children: <Widget>[
                  AnimatedPositioned(
                    top: _moved ? 160 : 20,
                    left: _moved ? 160 : 20,
                    width: 80,
                    height: 80,
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeInOutBack,
                    child: const ColoredBox(color: Colors.blue),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _toggle,
              child: const Text('Move'),
            ),
          ],
        ),
      ),
    );
  }
}
