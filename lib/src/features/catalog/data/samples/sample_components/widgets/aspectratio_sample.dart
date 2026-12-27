import 'package:material_ui/material_ui.dart';

const _ratios = <(String, double)>[
  ('16 / 9', 16 / 9),
  ('4 / 3', 4 / 3),
  ('1 / 1', 1),
];

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AspectRatioSample(),
    ),
  );
}

/// Sample demonstrating `AspectRatioSample`.
class AspectRatioSample extends StatelessWidget {
  /// Creates a [AspectRatioSample].
  const AspectRatioSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            for (final (label, ratio) in _ratios)
              Padding(
                padding: const EdgeInsets.all(8),
                child: SizedBox(
                  width: 200,
                  child: AspectRatio(
                    aspectRatio: ratio,
                    child: ColoredBox(
                      color: Colors.blue,
                      child: Center(
                        child: Text(
                          label,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                          ),
                        ),
                      ),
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
