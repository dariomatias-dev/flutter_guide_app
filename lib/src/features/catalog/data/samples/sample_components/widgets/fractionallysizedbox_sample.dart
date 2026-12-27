import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FractionallySizedBoxSample(),
    ),
  );
}

/// Sample demonstrating `FractionallySizedBoxSample`.
class FractionallySizedBoxSample extends StatefulWidget {
  /// Creates a [FractionallySizedBoxSample].
  const FractionallySizedBoxSample({super.key});

  @override
  State<FractionallySizedBoxSample> createState() =>
      _FractionallySizedBoxSampleState();
}

class _FractionallySizedBoxSampleState
    extends State<FractionallySizedBoxSample> {
  double _widthFactor = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              height: 120,
              color: Colors.blue.shade100,
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: _widthFactor,
                heightFactor: 1,
                child: const ColoredBox(color: Colors.blue),
              ),
            ),
            const SizedBox(height: 24),
            Text('Width: ${(_widthFactor * 100).round()}% of the parent'),
            Slider(
              value: _widthFactor,
              onChanged: (value) {
                setState(() {
                  _widthFactor = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
