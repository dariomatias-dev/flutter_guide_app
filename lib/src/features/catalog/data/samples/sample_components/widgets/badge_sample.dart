import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BadgeSample(),
    ),
  );
}

/// Sample demonstrating `BadgeSample`.
class BadgeSample extends StatefulWidget {
  /// Creates a [BadgeSample].
  const BadgeSample({super.key});

  @override
  State<BadgeSample> createState() => _BadgeSampleState();
}

class _BadgeSampleState extends State<BadgeSample> {
  bool _isVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Badge(
              isLabelVisible: _isVisible,
              child: const Icon(
                Icons.settings_outlined,
              ),
            ),
            const SizedBox(width: 24),
            Badge(
              isLabelVisible: _isVisible,
              label: const Text('99'),
              child: const Icon(
                Icons.email_outlined,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _isVisible = !_isVisible;
          });
        },
        child: Icon(
          _isVisible
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
        ),
      ),
    );
  }
}
