import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FittedBoxSample(),
    ),
  );
}

/// Sample demonstrating `FittedBoxSample`.
class FittedBoxSample extends StatelessWidget {
  /// Creates a [FittedBoxSample].
  const FittedBoxSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: WrapAlignment.center,
          children: <Widget>[
            for (final fit in <BoxFit>[
              BoxFit.contain,
              BoxFit.cover,
              BoxFit.fill,
              BoxFit.none,
            ])
              Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    width: 140,
                    height: 80,
                    color: Colors.blue.shade100,
                    child: FittedBox(
                      fit: fit,
                      clipBehavior: Clip.hardEdge,
                      child: const FlutterLogo(size: 120),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('BoxFit.${fit.name}'),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
