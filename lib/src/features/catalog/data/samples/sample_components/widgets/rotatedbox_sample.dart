import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RotatedBoxSample(),
    ),
  );
}

/// Sample demonstrating `RotatedBoxSample`.
class RotatedBoxSample extends StatelessWidget {
  /// Creates a [RotatedBoxSample].
  const RotatedBoxSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Wrap(
          spacing: 24,
          runSpacing: 24,
          alignment: WrapAlignment.center,
          children: <Widget>[
            for (var turns = 0; turns < 4; turns++)
              RotatedBox(
                quarterTurns: turns,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.blue,
                  child: Text(
                    'quarterTurns: $turns',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
