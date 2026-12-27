import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AnimatedOpacitySample(),
    ),
  );
}

/// Sample demonstrating `AnimatedOpacitySample`.
class AnimatedOpacitySample extends StatefulWidget {
  /// Creates a [AnimatedOpacitySample].
  const AnimatedOpacitySample({super.key});

  @override
  State<AnimatedOpacitySample> createState() => _AnimatedOpacitySampleState();
}

class _AnimatedOpacitySampleState extends State<AnimatedOpacitySample> {
  double _opacity = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            AnimatedOpacity(
              opacity: _opacity,
              duration: const Duration(
                milliseconds: 500,
              ),
              child: Image.asset(
                'assets/icons/flutter_icon.png',
                width: 200,
                height: 200,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _opacity = _opacity == 1.0 ? 0.0 : 1.0;
                });
              },
              child: Text(
                _opacity == 1.0 ? 'Hide' : 'Show',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
