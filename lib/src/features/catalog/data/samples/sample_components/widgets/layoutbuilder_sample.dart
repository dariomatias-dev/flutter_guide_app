import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LayoutBuilderSample(),
    ),
  );
}

/// Sample demonstrating `LayoutBuilderSample`.
class LayoutBuilderSample extends StatefulWidget {
  /// Creates a [LayoutBuilderSample].
  const LayoutBuilderSample({super.key});

  @override
  State<LayoutBuilderSample> createState() => _LayoutBuilderSampleState();
}

class _LayoutBuilderSampleState extends State<LayoutBuilderSample> {
  double _width = 280;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SizedBox(
              width: _width,
              height: 160,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 220;

                  return Flex(
                    direction: isWide ? Axis.horizontal : Axis.vertical,
                    children: const <Widget>[
                      Expanded(
                        child: ColoredBox(
                          color: Colors.blue,
                          child: SizedBox.expand(),
                        ),
                      ),
                      Expanded(
                        child: ColoredBox(
                          color: Colors.orange,
                          child: SizedBox.expand(),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            Text('Available width: ${_width.round()}'),
            Slider(
              min: 120,
              max: 320,
              value: _width,
              onChanged: (value) {
                setState(() {
                  _width = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
