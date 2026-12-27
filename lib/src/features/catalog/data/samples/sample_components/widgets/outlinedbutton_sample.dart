import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OutlinedButtonSample(),
    ),
  );
}

/// Sample demonstrating `OutlinedButtonSample`.
class OutlinedButtonSample extends StatelessWidget {
  /// Creates a [OutlinedButtonSample].
  const OutlinedButtonSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            OutlinedButton(
              onPressed: () {},
              child: const Text('Enabled'),
            ),
            const SizedBox(width: 12),
            const OutlinedButton(
              onPressed: null,
              child: Text('Disabled'),
            ),
          ],
        ),
      ),
    );
  }
}
