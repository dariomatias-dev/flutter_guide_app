import 'package:material_ui/material_ui.dart';

const _paddings = <(String, EdgeInsets)>[
  ('all(24)', EdgeInsets.all(24)),
  ('symmetric(horizontal: 48)', EdgeInsets.symmetric(horizontal: 48)),
  ('only(left: 64, top: 16)', EdgeInsets.only(left: 64, top: 16)),
];

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PaddingSample(),
    ),
  );
}

/// Sample demonstrating `PaddingSample`.
class PaddingSample extends StatelessWidget {
  /// Creates a [PaddingSample].
  const PaddingSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            for (final (label, padding) in _paddings)
              Container(
                margin: const EdgeInsets.all(8),
                color: Colors.blue.shade100,
                child: Padding(
                  padding: padding,
                  child: ColoredBox(
                    color: Colors.blue,
                    child: Text(
                      label,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
