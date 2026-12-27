import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AnimatedSizeSample(),
    ),
  );
}

/// Sample demonstrating `AnimatedSizeSample`.
class AnimatedSizeSample extends StatefulWidget {
  /// Creates a [AnimatedSizeSample].
  const AnimatedSizeSample({super.key});

  @override
  State<AnimatedSizeSample> createState() => _AnimatedSizeSampleState();
}

class _AnimatedSizeSampleState extends State<AnimatedSizeSample> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  AnimatedSize(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    alignment: Alignment.topCenter,
                    child: Text(
                      'Flutter is an open source framework for building '
                      'beautiful, natively compiled, multi-platform '
                      'applications from a single codebase. It renders every '
                      'pixel itself, so the interface looks the same '
                      'everywhere it runs.',
                      maxLines: _expanded ? null : 2,
                      overflow: _expanded
                          ? TextOverflow.visible
                          : TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _expanded = !_expanded;
                      });
                    },
                    child: Text(_expanded ? 'Show less' : 'Show more'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
