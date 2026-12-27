import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AbsorbPointerSample(),
    ),
  );
}

/// Sample demonstrating `AbsorbPointerSample`.
class AbsorbPointerSample extends StatefulWidget {
  /// Creates a [AbsorbPointerSample].
  const AbsorbPointerSample({super.key});

  @override
  State<AbsorbPointerSample> createState() => _AbsorbPointerSampleState();
}

class _AbsorbPointerSampleState extends State<AbsorbPointerSample> {
  bool _absorbing = true;
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Taps: $_count'),
            const SizedBox(height: 16),
            AbsorbPointer(
              absorbing: _absorbing,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _count++;
                  });
                },
                child: const Text('Tap me'),
              ),
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Absorb taps'),
              value: _absorbing,
              onChanged: (value) {
                setState(() {
                  _absorbing = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
