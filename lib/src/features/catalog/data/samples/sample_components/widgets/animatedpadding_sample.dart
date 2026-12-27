import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AnimatedPaddingSample(),
    ),
  );
}

/// Sample demonstrating `AnimatedPaddingSample`.
class AnimatedPaddingSample extends StatefulWidget {
  /// Creates a [AnimatedPaddingSample].
  const AnimatedPaddingSample({super.key});

  @override
  State<AnimatedPaddingSample> createState() => _AnimatedPaddingSampleState();
}

class _AnimatedPaddingSampleState extends State<AnimatedPaddingSample> {
  double _padding = 16;

  void _togglePadding() {
    setState(() {
      _padding = _padding == 16 ? 64 : 16;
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
              width: 240,
              height: 240,
              color: Colors.blue.shade100,
              child: AnimatedPadding(
                padding: EdgeInsets.all(_padding),
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                child: const ColoredBox(color: Colors.blue),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _togglePadding,
              child: const Text('Change padding'),
            ),
          ],
        ),
      ),
    );
  }
}
