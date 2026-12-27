import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TweenAnimationBuilderSample(),
    ),
  );
}

/// Sample demonstrating `TweenAnimationBuilderSample`.
class TweenAnimationBuilderSample extends StatefulWidget {
  /// Creates a [TweenAnimationBuilderSample].
  const TweenAnimationBuilderSample({super.key});

  @override
  State<TweenAnimationBuilderSample> createState() =>
      _TweenAnimationBuilderSampleState();
}

class _TweenAnimationBuilderSampleState
    extends State<TweenAnimationBuilderSample> {
  double _progress = 0.7;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TweenAnimationBuilder<double>(
              // Only the end changes: it animates from the current value.
              tween: Tween<double>(begin: 0, end: _progress),
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return Column(
                  children: <Widget>[
                    SizedBox.square(
                      dimension: 120,
                      child: CircularProgressIndicator(
                        value: value,
                        strokeWidth: 10,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text('${(value * 100).round()}%'),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _progress = _progress == 0.7 ? 0.25 : 0.7;
                });
              },
              child: const Text('Change progress'),
            ),
          ],
        ),
      ),
    );
  }
}
